# LLVM BOLT 完整菱形分支优化实验报告

实验日期为 2026 年 11 月 28 日和 30 日。开发基线为 LLVM `llvmorg-23.1.6`，另在 11 月 30 日固定的上游 `main` 快照上独立构建并验证。同一份补丁用于两个基线。[代码补丁](cmov-diamond.patch) · [设计文档](design.md) · [材料索引](materials-index.md)

## 1. 实验问题与结论

对于“条件成立时取寄存器 A，否则取寄存器 B”的代码，CPU 可以跳转到相应赋值，也可以用条件移动指令（CMOV）直接选值。两条路径各自赋值后重新汇合，称为完整菱形。CPU 猜错跳转方向后，要丢弃错误路径上已开始的工作。实验用真实采样挑出经常猜错的菱形，分别测量热点和完整应用耗时，并检查候选不合格时的输出。

| 问题 | 实验回答 |
| --- | --- |
| 难预测的热点能快多少？ | 在主线快照上，32 位纯 C 像素混合程序处理乱序输入的用时从 104.13 ms 降到 30.10 ms，24 对测量的配对降幅为 **71.34%**。 |
| 真实应用能得到多少收益？ | 未修改的 libpng 1.6.37 在 GCC `-Og` 下有一处分支被改写。完整 PNG 往返的配对用时在固定版下降 **0.39%**，在主线快照下降 **0.25%**。主线的 95% 区间为 **[−0.57%, +0.09%]**，仍容许小幅回退。 |
| 什么情况下会跳过？ | 训练显示分支容易预测，或编译器生成的机器码已没有合格菱形时，相关对照组的开关两份 ELF 逐字节相同。实际观察到这一结果的负载包括连续段训练的受控程序、`-O2` 的 libpng 和 `llvm-cxxfilt`。 |

## 2. 对照、平台与统计方法

固定版本提交为 `5b10d2d74929eae78912771222c9855af97496f4`，主线快照为 `8967b2cf0f306f1cbcc6fe22223fd40447972fc3`（工具报告 LLVM `24.0.0git`）。第一版 `v1` 支持两臂各做一次 64 位寄存器赋值。最终版 `v2` 增加 32 位赋值和源、目的寄存器重合时的处理，并保护异步栈展开。固定版本比较 `off`、`v1`、`v2`，其中 `off` 由最终版工具生成。首轮 64 位实验单独使用第一版工具测开关。主线只比较同一最终版工具的 `off` 和 `on`。[首轮工具与数据](build/experiment/summary.json) · [主线工具版本与构建](build/main-8967b2c/toolchain-and-tests.txt)

同一对照组共享输入 ELF 和训练 profile，均开启原有的 `--cmov-conversion`。实验组额外开启默认关闭的 `--cmov-conversion-diamond`。候选须有两条正计数边，合计至少 1,000，且观测失预测占比至少为 15%。运行 `perf record -e cycles:u -j any,u -c 4099` 采集用户态近期分支记录（LBR），再由 `perf2bolt` 聚合。这个占比用于训练时决策。下文的分支失预测变化来自测试时对整个进程计数。比较 ELF 时均关闭记录命令行的 `.note.bolt_info`，避免开关名字本身造成文件差异。[实现与默认选项](../../../bolt/lib/Passes/CMOVConversion.cpp) · [基准测量脚本](benchmark/run.py)

性能测量使用 Ubuntu 22.04.5、Linux 6.8.0-65-generic、Intel Xeon Platinum 8558、GCC 12.3 和 perf 6.8.12。所有计时进程固定在共享宿主机的逻辑 CPU 8，先预热，再平衡组内执行顺序。运行时间取整个进程的 `duration_time`，四项硬件计数均为用户态。表中毫秒数是各组的中位数；百分比则先对每一对相同输入计算 `100 × (实验组用时 / 对照组用时 − 1)`，再取中位数。负数表示用时下降。95% 区间由同工况内的配对结果重采样 5,000 次得到，因此不能用表中两个中位数直接相除复算配对百分比。[配对统计代码](benchmark/run.py) · [三组比较代码](benchmark/run_blend.py)

## 3. 受控负载

### 3.1 第一版的 64 位标量选择与列投影

标量程序每个元素调用一次选择函数；列投影把同样的选择放在循环里，从两列中选值并写回。关键指令由汇编固定。两类输入真假都各半，乱序组打乱真假顺序，连续段组每 1,024 个元素变换一次。每轮处理 262,144 个元素。训练 512 轮，每个测试进程 128 轮。六种工况各有 24 对，合计 288 次计时。乱序训练中，标量和列投影观测到的失预测占比分别为 29.19% 和 26.19%，各转换一处；连续段训练的两者均低于 0.1%，各跳过一处。[负载代码](benchmark/select.S) · [驱动与输入生成](benchmark/driver.c)

| 负载 | 训练 → 测试 | off → on 中位用时（ms） | 配对变化 [95% 区间] |
| --- | --- | ---: | ---: |
| 标量选择 | 乱序 → 乱序 | 195.17 → 49.14 | −74.79% [−74.88%, −74.65%] |
| 列投影 | 乱序 → 乱序 | 176.76 → 34.96 | −80.13% [−80.30%, −80.06%] |
| 标量选择 | 连续段 → 连续段 | 59.84 → 59.68 | −0.45% [−0.93%, +0.22%] |
| 列投影 | 连续段 → 连续段 | 33.01 → 32.94 | −0.40% [−1.52%, +0.72%] |
| 标量选择 | 乱序 → 连续段 | 59.66 → 48.19 | −19.18% [−19.92%, −18.34%] |
| 列投影 | 乱序 → 连续段 | 32.74 → 32.98 | +0.18% [−0.42%, +1.12%] |

乱序测试下，整个进程的分支失预测分别减少 99.99% 和 99.21%。改用连续段测试已改写的列投影时，失预测仍减少 91.23%，用时区间却跨过零。这表明程序总用时还取决于其他工作。最终版重放四份归档 profile，所得八份开关 ELF 均与首轮相应文件逐字节一致；表中耗时取自第一版当时的运行。[原始 CSV](build/experiment/measurements.csv) · [计数器和区间](build/experiment/summary.json) · [八份 ELF 复核](build/compat-v2/checks.csv)

### 3.2 最终版的 32 位纯 C 像素混合

`blend_pixel` 根据两个方向的梯度，选择给哪个像素样本分配 3/4 权重。GCC `-Og` 自然生成一个 32 位菱形，`-O2` 已生成 CMOV。驱动始终用 `-O2`，每个输出用独立算式核对。BOLT 在本实验用 `--funcs=blend_pixel` 隔离该函数，计时仍包含整个进程的初始化、计算与校验。每轮 262,144 个像素，训练 1,024 轮，每个测试进程 64 轮。每个工况 24 个测试种子，两组按 AB/BA 交替，三组使用全部六种次序各四次。固定版共 288 次计时，主线共 192 次。[纯 C 函数](benchmark/blend.c) · [测试驱动](benchmark/blend_driver.c) · [采样和执行脚本](benchmark/run_blend.py)

| 编译与训练 → 测试 | 固定版 off / v1 / v2（ms） | 固定版 v2 相对 v1 [95% 区间] | 主线 off → on（ms） | 主线 on 相对 off [95% 区间] |
| --- | ---: | ---: | ---: | ---: |
| `-Og` 乱序 → 乱序 | 103.78 / 104.07 / 30.11 | −71.03% [−71.44%, −69.87%] | 104.13 → 30.10 | −71.34% [−71.95%, −70.70%] |
| `-Og` 乱序 → 连续段 | 28.82 / 29.01 / 28.50 | −2.08% [−4.77%, +0.61%] | 29.50 → 28.50 | −3.36% [−4.92%, −1.49%] |
| `-Og` 连续段 → 连续段 | 29.57 / 30.01 / 29.36 | −1.65% [−4.58%, +1.41%] | 29.15 → 29.14 | +0.53% [−0.39%, +2.86%] |
| `-O2` 乱序 → 乱序 | 30.55 / 29.99 / 30.67 | +0.92% [−1.07%, +4.54%] | 30.34 → 30.33 | +0.70% [−3.52%, +3.69%] |

乱序训练在目标分支观测到 6,819 次失预测、25,021 次边计数。固定版上，v1 保留跳转，v2 将其改成 `movl` 和 `cmovael`，v2 相对 off 的用时下降 70.84%；相对 v1 的用户态 cycles、instructions、branches、branch misses 分别下降 69.98%、2.64%、32.63%、96.87%。连续段训练只有 6/7,025 次失预测，按门槛跳过。表中后两行在各自基线内生成完全相同的 ELF，毫秒读数的差异反映了同一程序重复运行的波动。[第一版反汇编](build/blend-final/Og-shuffled.v1.asm) · [最终版反汇编](build/blend-final/Og-shuffled.v2.asm) · [固定版 CSV](build/blend-final/measurements.csv) · [固定版统计](build/blend-final/summary.json) · [主线 CSV](build/main-8967b2c/blend/measurements.csv) · [主线统计](build/main-8967b2c/blend/summary.json)

## 4. 真实应用与端到端测量

未修改的 libpng 1.6.37 和配套 `pngtest` 分别以 GCC `-Og`、`-O2` 编译，整程序交给 BOLT。训练使用 `grass.png`、`camera.png` 各 30 次。在 `-Og` 编码器的 Paeth 滤波函数 `png_setup_paeth_row` 中，一个寄存器选择分支有 611/2,579（23.69%）的观测失预测。第一版跳过，最终版在两个 LLVM 基线上都转换一处，目标函数内的 CMOV 从四条增至五条。在 `-O2` 整库中，候选数为零，开关 ELF 相同，验证了两张留出图片的输出，没有对这组相同文件重复计时。[库构建与训练脚本](benchmark/prepare_png.sh) · [目标函数的 BOLT 日志](build/experiment-libpng-source/Og/v2.log) · [主线反汇编计数](build/main-8967b2c/evidence/summary.json)

端到端测试使用留出的 `coins.png` 和 `brick.png`。文件预热后，每个进程把两张图各往返四次，共八次完整读取、解码、重新编码、压缩和写出。每个基线 48 对，平衡开关次序与两张图的先后次序。逐图解码核对像素，并将开关输出的 PNG 与原程序重编码输出逐字节比较；每次计时结束再核对最后一张输出的哈希。[照片来源](build/experiment-libpng-source/photos/SOURCES.txt) · [测量与输出验证脚本](benchmark/png_paeth.py)

| BOLT 基线 | off → on（ms） | 配对用时变化 [95% 区间] | CPU 周期 | 指令数 | 分支数 | 分支失预测数 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 固定版 23.1.6 | 212.51 → 212.08 | −0.39% [−0.64%, −0.15%] | −0.32% | +0.013% | −0.34% | −1.38% |
| 主线快照 | 212.90 → 211.73 | −0.25% [−0.57%, +0.09%] | −0.32% | +0.013% | −0.34% | −1.39% |

两次构建都减少了计算周期和分支失预测。受改写的仅是编码器中的一处选择，完整进程还执行了解码、压缩和文件读写。固定版观测到小幅端到端收益；主线的用时区间横跨零。两次测量使用同一台机器、同一份训练采样和同一对测试照片，区间描述这两张照片在该宿主机上的重复运行波动。[固定版 CSV](build/paeth-tag/measurements.csv) · [固定版统计](build/paeth-tag/summary.json) · [主线 CSV](build/main-8967b2c/paeth/measurements.csv) · [主线统计](build/main-8967b2c/paeth/summary.json)

两个额外的整程序对照检验了“开启但跳过”。`llvm-cxxfilt` 使用来自 `lld` 的 94,008 个不同符号训练，各输入 32 次，再用来自 `llc` 的 20,000 个不重合符号测试。发行版 libpng 则用两张 LLVM 文档图片各训练 48 次，再往返另外两张图片。两个程序均无合格候选，每个基线各自的开关 ELF 相同，文本或 PNG 的输出也与原程序逐字节一致。这两组记录的是候选数、ELF 和功能输出，没有单列运行耗时。[符号解码数据](build/experiment-cxxfilt/summary.json) · [发行版 PNG 校验](build/experiment-pngtest/hashes.txt) · [主线回放结果](build/main-8967b2c/evidence/summary.json)

## 5. 正确性与验收

| 验证对象 | 方法与实际结果 |
| --- | --- |
| 值和条件标志 | 16 个 x86 条件码 × 2 种位宽 × 5 种寄存器组合，共 160 个函数。每函数 64 组输入，独立计算完整 RAX 及 CF、PF、AF、ZF、SF、OF。每个被测二进制的 10,240 组均匹配。固定版的 off、v1、v2 分别转换 0、32、160 个函数，主线最终版也转换 160 个。[验证器](benchmark/verify_conditions.py) · [固定版结果](build/conditions-v2/summary.json) · [主线结果](build/main-8967b2c/evidence/summary.json) |
| 异步栈回溯 | 如果展开规则依赖目的寄存器，两条选值指令之间的暂态会影响调试器。GDB 在第一版对应窗口回溯失败。最终版跳过这项危险改写，能回溯至调用者 `_start`。[回归用例](../../../bolt/test/X86/cmov-conversion-diamond-cfi.s) · [修复前](build/conditions-v2/async-unwind/v1.gdb.log) · [修复后](build/conditions-v2/async-unwind/v2.gdb.log) |
| LLVM BOLT x86 回归 | 固定版 355 项中 352 项通过、2 项不支持、1 项预期失败；主线 389 项中 386 项通过、2 项不支持、1 项预期失败。两个基线的意外失败均为 0。[固定版 lit 日志](build/clang20-lit/final-x86.log) · [主线 lit 日志](build/main-8967b2c/final-x86-lit.log) |
| 镜像回放 | 两份 linux/amd64 镜像从归档回读，在无网络的隔离环境里各通过 10/10 项。宿主机 Docker socket 权限不足，原实验没有通过 Docker daemon 执行 `load/run`。[固定版回放](build/delivery/replay.log) · [主线回放](build/main-8967b2c/delivery/replay.log) |

## 6. 适用范围与复现

当热点反复在两个已就绪的寄存器值之间做选择、且训练时经常猜错分支时，消除跳转的收益最明显。编译器已生成 CMOV、统计样本不足、失预测率低、含不支持的访存或栈展开依赖时，优化会跳过。对于报告中实际跳过的负载，完整 ELF 相同为“该选项没有改变目标程序”提供了直接证据。一个已按乱序训练改写的程序，部署后遇到更可预测的输入，仍会执行原先选定的 CMOV。第 3.1 节的列投影在这种输入变化下测得用时增加 0.18%，其 95% 区间的上端为 +1.12%。跨 CPU、更多生产输入以及 BOLT 重写过程自身的时间和内存开销，均未在本实验中测量。

以下命令从**本文档所在目录**执行。在支持 Docker 的 x86-64 Linux 上可先离线复核主线的功能结果。后两步在有用户态 perf 计数器的 Linux 主机上使用归档 profile 重新计时，输出写入新的临时目录。需要 Python 3.11+、GCC、perf、taskset 和 Pillow。示例使用原实验的 CPU 8，在其他主机应改为允许绑定的 CPU。受控负载脚本会核对输入 ELF 与采样记录的哈希，原实验使用上述 GCC 版本。[镜像说明](container/README.md) · [其他复现实验命令](change-report.md#交付与复现)

```bash
docker load -i build/main-8967b2c/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:main-8967b2c
```

```bash
main_bin="$PWD/build/main-8967b2c/obj/bin"
photos="$PWD/build/experiment-libpng-source"
results=$(mktemp -d)
cpu=8
python3 benchmark/run_blend.py --tools "$main_bin" --v2 "$main_bin/llvm-bolt" \
  --profiles build/blend-round2 --out "$results/blend" --cpu "$cpu" --blocks 24
python3 benchmark/png_paeth.py --bolt "$main_bin/llvm-bolt" \
  --profiles "$photos" --photos "$photos/photos" --out "$results/paeth" --cpu "$cpu"
```

本报告引用五份正式计时 CSV，共 **960 次进程运行**（288 + 288 + 192 + 96 + 96）。训练、预热、语义测试、镜像回放和中间试运行均未计入。
