# 用条件移动优化 LLVM BOLT 中的完整菱形分支

**52315903002 盛子骜**

[代码补丁](cmov-diamond.patch) · [容器运行说明](container/README.md) · [实验报告](experiment-report.md)

## 1. 问题描述

假设要混合两个像素，水平和垂直方向的像素值分别是 80 和 120。[像素混合函数](benchmark/blend.c)会比较两个方向的梯度，给梯度较小的方向分配 3/4 的权重。选中 80 时，混合结果是 90。选中 120 时，结果是 110。

```c
uint32_t preferred = gradient_x < gradient_y ? sample_x : sample_y;
return (sample_x + sample_y + 2 * preferred + 2) >> 2;
```

用 GCC 的 `-Og` 选项编译这个函数，第一行会生成一次条件跳转。两条路径各自把一个像素值复制到同一个寄存器，再汇合到第二行的加权计算。这种先分开、再汇合的控制流叫作**完整菱形**。

```text
           gradient_x < gradient_y
              /              \
           true              false
            /                  \
  preferred = sample_x   preferred = sample_y
            \                  /
             \                /
              weighted_average
```

CPU 会先预测跳转方向，提前执行后面的指令。如果相邻像素的选择没有规律，CPU 就容易猜错。每猜错一次，它都要丢弃在错误路径上已经做的工作。对于一次简单的寄存器赋值，这笔开销可能远高于赋值本身。

BOLT 可以根据程序运行时采集的分支信息，直接改写编译、链接后的可执行文件。在本项目采用的 [LLVM 主线提交 `8967b2c`](build/upstream-check/review.md) 中，原有的 `CMOVConversion` 能处理三角形分支，即一条路径执行赋值，另一条直接到达汇合点。上例的两条路径都要赋值，原有规则匹配不到。本项目扩展了这项优化，让 BOLT 也能消除完整菱形中难以预测的跳转。

## 2. 优化设计

### 用条件移动选值

对上面的像素选择，可以先把 `sample_x` 放进结果寄存器。如果 `gradient_x >= gradient_y`，再用条件移动指令（CMOV）把结果换成 `sample_y`。这样，无论选择哪个像素，CPU 都沿着同一条指令序列执行。

[原程序](build/main-8967b2c/blend/Og-shuffled.off.asm)用 `jae` 跳转到另一条赋值路径。[改写后的程序](build/main-8967b2c/blend/Og-shuffled.v2.asm)只用三条指令完成选择。中间的 `movl` 会保留比较产生的标志，因此最后一条 `cmovael` 仍能判断两个无符号梯度的大小。

```asm
cmpl    %esi, %edi      # 比较 gradient_x 和 gradient_y
movl    %edx, %eax      # 先选 sample_x
cmovael %ecx, %eax      # 若 gradient_x >= gradient_y，改选 sample_y
```

### 哪些分支值得改写

同样是两个方向各选一半，[随机打乱顺序](build/main-8967b2c/blend/Og-shuffled.v2.rewrite.log)时，BOLT 根据采样估算出的失预测率为 **27.25%**。改成[每 1,024 个像素切换一次方向](build/main-8967b2c/blend/Og-runs.v2.rewrite.log)，失预测率就降到了 **0.09%**。后一种情况下，CPU 通常能提前沿正确路径执行，而 CMOV 要等比较结果就绪才能确定选哪个值，保留跳转更合适。

新选项 `--cmov-conversion-diamond` 默认关闭，使用时和 `--cmov-conversion` 一起开启。BOLT 要求两条路径的采样计数都大于零，再用观测到的预测错误次数除以两条路径的计数之和，估算失预测率。按下表的默认阈值，只有乱序输入对应的分支会被改写。

| 可调参数 | 默认值 | 作用 |
| --- | ---: | --- |
| `--cmov-conversion-diamond-min-branch-count` | 1,000 | 两条路径的合计计数至少达到这个值，避免用过少的样本做决定 |
| `--cmov-conversion-diamond-misprediction-threshold` | 15% | 失预测率达到这个值，且采样确实观测到预测错误，才考虑改写 |

## 3. 实现细节

**识别完整菱形。** [`getDiamondMove` 和 `tryConvertDiamond`](../../../bolt/lib/Passes/CMOVConversion.cpp) 一起检查指令和控制流。两个赋值块必须位于同一函数片段，各用一条同宽的 32 位或 64 位寄存器 `MOV` 写入同一目标，随后到达同一汇合块。如果还有其他代码能直接跳进任一赋值块，BOLT 就不能删除它。

**保留原来的寄存器值。** 如果原程序写的是 `dst = cond ? dst : b`，先执行 `dst = b` 就会丢掉条件成立时需要的旧值。此时只要反转条件，在 `cond` 不成立时把 `b` 移入 `dst` 即可。具体生成哪些指令，取决于[源寄存器和目标寄存器的关系](../../../bolt/test/X86/cmov-conversion-diamond.s)。

| 两条路径的赋值关系 | 生成的指令 |
| --- | --- |
| 两个来源不同，且都与目标不同 | 一条 `MOV` 写入默认值，再用一条 `CMOV` 按条件覆盖 |
| 其中一条路径保留目标原值 | 一条 `CMOV`，必要时反转条件 |
| 两条路径的来源相同，且与目标不同 | 一条 `MOV` |
| 两条路径都把目标复制给自己 | 64 位时省去复制。32 位时保留一条 `MOV`，因为写入低 32 位还会清零高 32 位 |

**保护栈回溯。** 在 `MOV` 和 `CMOV` 之间，目标寄存器暂时存着默认值。如果调试器恰在此时暂停程序，又要靠这个寄存器定位调用者，就可能读到错误的栈帧地址。BOLT 在生成这两条指令前检查帧指针和调用帧信息（CFI）。当回溯依赖这个寄存器，或展开规则过于复杂、无法判断时，BOLT 会保留原跳转。[栈回溯测试](../../../bolt/test/X86/cmov-conversion-diamond-cfi.s)

完成检查后，BOLT 把选值指令放到判断块末尾，删除原跳转，让判断块直接连到汇合块。新边的执行计数等于原来两条边的计数之和，原来的两个赋值块由 BOLT 统一清理。

## 4. 实验验证

### 热点和完整应用各快了多少

实验在共享的 Intel Xeon Platinum 8558 服务器上进行，所有测试都绑定到同一个逻辑 CPU。像素混合函数和 libpng 1.6.37 均用 GCC `-Og` 编译。主线版 BOLT 对同一份可执行文件使用相同的采样数据，只切换菱形优化开关。预热后交替运行两个版本，分别统计整个进程的用时中位数。表中最后一列先按相同输入逐对计算用时变化，再取中位数。

| 负载 | 关闭优化 | 开启优化 | 配对用时变化及 95% 置信区间 |
| --- | ---: | ---: | ---: |
| [像素混合](build/main-8967b2c/blend/summary.json)，乱序输入，24 对 | 104.13 ms | 30.10 ms | −71.34% [−71.95%, −70.70%] |
| [libpng 完整读写](build/main-8967b2c/paeth/summary.json)，48 对 | 212.90 ms | 211.73 ms | −0.25% [−0.57%, +0.09%] |

两个程序都只改写了一处分支，收益却相差很大。像素混合程序每处理一个像素就要做一次难预测的选择。消除这次跳转后，整个进程的分支预测错误减少了 **96.88%**，用时缩短了 **71.34%**。

在 libpng 中，BOLT 改写了 Paeth 滤波函数 `png_setup_paeth_row` 里的一处选择。测试用了两张未参与采样的图片，每个进程把它们各读写四次，重编码结果与原程序逐字节一致。完整读写还包括解码、压缩和文件操作。整个进程的分支预测错误只减少了 **1.39%**，用时变化的置信区间包含零，看不出稳定的端到端加速。

### 哪些程序保留了原有代码

用连续段输入采样时，像素选择的失预测率很低，BOLT 保留了原跳转。用 `-O2` 编译同一个函数时，[GCC 已经生成了条件移动](build/main-8967b2c/blend/O2-shuffled.off.asm)。BOLT 在 `-O2` 版本的 libpng 和 LLVM 符号解码工具 [`llvm-cxxfilt`](build/main-8967b2c/evidence/summary.json) 中也没有找到合适的菱形。

为了直接比较文件，实验用 `--bolt-info=false` 关闭了 BOLT 写入命令行信息的功能。上述四组对照中，开关两种设置生成的可执行文件都逐字节相同。

### 改写是否影响计算结果和调试

[指令测试](build/main-8967b2c/evidence/summary.json)覆盖 16 种 x86 条件码、两种位宽和五种寄存器组合，共 160 个函数。每个函数用 64 组输入检查完整的 RAX 寄存器值和六个算术标志位，10,240 组结果全部符合预期。

在依赖目标寄存器恢复栈帧的用例中，BOLT 保留了原跳转，[GDB 能从 `CfaReg` 回溯到调用者 `_start`](build/conditions-v2/async-unwind/v2.gdb.log)。在 [LLVM 主线](build/main-8967b2c/final-x86-lit.log)和 [`llvmorg-23.1.6`](build/clang20-lit/final-x86.log) 上应用同一份补丁后，两套 BOLT x86 回归测试均无意外失败。

## 5. 局限性

当前实现面向带重定位信息和有效分支采样的 x86-64 用户态 ELF。两个候选值都必须已经在寄存器中。如果某条路径还要从内存读值，提前读取就可能访问原本不会触及的地址，因此这类分支保留原有执行方式。

BOLT 在重写程序时就决定了是否使用 CMOV。即使后续输入变得更有规律，程序也不会自动换回跳转。在[列投影实验](build/experiment/summary.json)中，程序逐行从两列数据中选取一个值。用乱序数据指导优化，再处理连续段输入时，用时变化为 +0.18%，95% 置信区间为 −0.42% 至 +1.12%。这组结果说明，采样时除了要考虑两种选择各占多少，还要尽量保留它们在实际负载中出现的顺序。
