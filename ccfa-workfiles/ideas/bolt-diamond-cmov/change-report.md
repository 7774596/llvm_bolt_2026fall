# LLVM BOLT 完整菱形分支优化改动报告

**52315903002 盛子骜**

[设计文档](design.md) · [代码补丁](cmov-diamond.patch) · [实验报告](experiment-report.md) · [材料索引](materials-index.md)

## 补丁改了什么

假设一段代码在条件成立时执行 `dst = a`，否则执行 `dst = b`。两条路径各有一次赋值，随后又回到同一段代码。原有的 BOLT 条件移动优化要求其中一条路径直接到达汇合点，因此会漏掉这种完整菱形。

这份补丁扩展了 `CMOVConversion`。当两个值都在寄存器里，而且 CPU 经常猜错跳转方向时，BOLT 可以先把一个值写进 `dst`，再用条件移动指令（CMOV）决定是否换成另一个值。选值过程不再需要条件跳转。项目沿用了 BOLT 的 [x86 指令构造接口](../../../bolt/lib/Target/X86/X86MCPlusBuilder.cpp)，新增的逻辑集中在识别菱形、选择赋值顺序和判断是否值得改写。

[补丁](cmov-diamond.patch)共修改 4 个文件，新增 578 行，其中 343 行用于回归测试。

| 文件 | 主要改动 |
| --- | --- |
| [CMOVConversion.h](../../../bolt/include/bolt/Passes/CMOVConversion.h) | 声明菱形转换入口，为这类转换单独统计候选数和改写数 |
| [CMOVConversion.cpp](../../../bolt/lib/Passes/CMOVConversion.cpp) | 解析选项，检查分支结构和采样数据，生成指令并更新控制流图 |
| [cmov-conversion-diamond.s](../../../bolt/test/X86/cmov-conversion-diamond.s) | 检查开关、位宽、寄存器重合和各类应保留跳转的情况 |
| [cmov-conversion-diamond-cfi.s](../../../bolt/test/X86/cmov-conversion-diamond-cfi.s) | 验证栈回溯依赖目标寄存器时，哪些改写可以安全执行 |

同一份补丁可以应用于项目选定的 [LLVM 主线提交 `8967b2c`](build/upstream-check/review.md) 和开发基线 `llvmorg-23.1.6`（`5b10d2d`）。两份源码分别应用补丁后，转换实现和测试逐字节相同，头文件仅有上游注释中 `brstack` 与 `LBR` 的用词差异。[补丁应用与文件比对](build/delivery/project1-check-2026-12-10/patch.log)

## BOLT 怎样决定是否改写

### 先检查控制流

新选项 `--cmov-conversion-diamond` 默认关闭，与原有的 `--cmov-conversion` 一起开启。`runOnFunction` 遍历基本块时先尝试匹配完整菱形。没有完成转换的基本块仍会进入原有的三角形匹配流程。

`tryConvertDiamond` 从一条条件跳转出发，沿跳转和顺序执行两条路径分别向前看一个基本块。`getDiamondMove` 检查这两个块是否各有一条寄存器 `MOV`，末尾可以再有一条直接跳向汇合点的无条件跳转。两个块都只能从当前判断块进入，写入同一目标寄存器，位宽同为 32 位或 64 位。判断块、两个赋值块和共同的汇合块都要在同一个函数片段内。

这些要求决定了 BOLT 能否安全删除两个赋值块。例如，另一个入口可能仍要跳到其中一块，提前读取内存也可能访问原本不会触及的地址。对于额外入口、访存、写栈指针或混合位宽的分支，BOLT 保留原代码。

该路径处理带重定位信息的 x86-64 用户态 ELF。函数须有匹配的分支采样数据。仅有推断数据、含跳转表或异常处理范围、有指向函数内部的数据重定位、控制流未知的函数都会跳过这项优化。

### 再判断预测错误是否足够频繁

两条路径的计数都必须大于零。BOLT 将观测到的预测错误次数相加，再除以两条路径的计数之和。若顺序执行路径的次数由采样轨迹推得，它仍计入分母。缺失的预测错误次数不计入分子。

| 选项 | 默认值 | 判断依据 |
| --- | ---: | --- |
| `--cmov-conversion-diamond-min-branch-count` | 1,000 | 两条路径合计计数的下限 |
| `--cmov-conversion-diamond-misprediction-threshold` | 15% | 失预测率的下限，且至少要观测到一次预测错误 |

以像素混合函数 `blend_pixel` 为例，在[乱序输入](build/main-8967b2c/blend/Og-shuffled.v2.rewrite.log)下，25,021 次分支计数中有 6,819 次预测错误，估算失预测率为 27.25%。在[连续段输入](build/main-8967b2c/blend/Og-runs.v2.rewrite.log)下，7,025 次计数中只有 6 次预测错误，失预测率约为 0.09%。两组的样本都够多，只有前一组超过 15% 的门槛。

加上 `-v=2` 可以查看每个函数的 `CMOVDiamond` 统计。上面两组分别显示 `converted static 1/1` 和 `converted static 0/1`。分母表示通过结构、计数和指令检查的候选数，分子表示最终改写数。日志中的失预测数来自采样，测试时整个进程的实际变化见[实验报告](experiment-report.md)。

## 生成的指令为什么与原程序等价

### 赋值顺序取决于寄存器是否重合

通常，BOLT 用 `MOV` 写入顺序执行路径的值，再用原跳转的条件码生成 `CMOV`。两条指令都保留比较产生的标志位。若条件成立时恰好需要目标寄存器的旧值，直接写入默认值就会破坏它。

以 `dst = cond ? dst : b` 为例，BOLT 会把条件反过来，只在 `cond` 为假时把 `b` 写入 `dst`。其他情况也可以根据源寄存器和目标寄存器的关系简化。

| 原来的赋值 | 改写结果 |
| --- | --- |
| 两个来源不同，且都与目标不同 | 一条 `MOV` 加一条 `CMOV` |
| 只有一条路径把目标复制给自己 | 一条 `CMOV`，必要时反转条件 |
| 两个来源相同，且与目标不同 | 一条 `MOV` |
| 两条路径都把目标复制给自己 | 64 位可以全部省去，32 位保留一条 `MOV` |

最后一种情况需要区分位宽。在 x86-64 上，执行 `movl %eax, %eax` 会清零 `RAX` 的高 32 位。如果直接删掉这条指令，高位就可能留下旧值。对于只生成一条 32 位 `CMOV` 的情况，即使条件为假，高 32 位也会清零，与原来两条路径的写入效果一致。

### 在两条指令之间暂停，也要能找到调用者

[初版](build/revision1/cmov-diamond.patch)只处理 64 位寄存器赋值，并要求每条路径的来源与目标不同。它能正确算出最终结果，却可能在写入默认值之后、执行 `CMOV` 之前破坏栈回溯。在测试函数 `CfaReg` 中，调试器需要用 `RAX` 定位调用者。若恰好在这个位置暂停，调试器就会把临时值当成栈帧地址。[初版的 GDB 输出](build/conditions-v2/async-unwind/v1.gdb.log)显示回溯停在了当前函数。

提交版先核对判断块出口与其余三个块入口的调用帧信息（CFI）是否一致。需要生成两条指令时，`mayClobberUnwindRegister` 还会检查帧指针、调用约定要求保留的寄存器和函数的栈展开规则。若回溯可能读到临时值，或表达式过于复杂而无法判断，就保留原跳转。在同一个用例中，[GDB 能从 `CfaReg` 回溯到 `_start`](build/conditions-v2/async-unwind/v2.gdb.log)。只生成一条指令时没有这个中间状态。

### 更新控制流图

所有检查通过后，BOLT 才会删除判断块末尾的跳转、写入选值指令，并把判断块直接连到汇合块。原来两条路径上的执行次数相加，作为新边的计数。新边的失预测信息标记为推断值。随后，BOLT 删除两个失去入口的赋值块，并根据代码布局修复跳转。

## 怎样验证改动

[寄存器测试](benchmark/verify_conditions.py)组合了 16 种 x86 条件码、两种位宽和五种寄存器关系，生成 160 个函数。每个函数输入 64 组数据，测试程序独立计算完整的 `RAX` 值和六个算术标志位。每个被测程序的 10,240 组结果都与预期一致。

| 对照 | 改写函数数量 | 这组对照验证了什么 |
| --- | ---: | --- |
| 关闭菱形优化（`off`） | 0 | 原有转换不会改写这些完整菱形 |
| [初版（`v1`）](build/conditions-v2/summary.json) | 32 | 仅覆盖两种不涉及自拷贝的 64 位寄存器组合 |
| [提交版（`v2`）](build/main-8967b2c/evidence/summary.json) | 160 | 同时覆盖 32 位、64 位和全部五种寄存器组合 |

扩大覆盖范围后，GCC `-Og` 生成的 32 位像素选择和 libpng 的 [Paeth 滤波分支](build/experiment-libpng-source/Og/v2.log)都能得到改写。主线版 BOLT 在乱序像素混合实验中使配对用时缩短了 71.34%。完整 PNG 读写的用时变化为 −0.25%，95% 置信区间为 −0.57% 至 +0.09%，尚看不出稳定加速。两种程序的输出都通过了校验。

对已支持的 64 位标量选择和列投影，提交版用四份相同的采样数据分别重写开关两组程序。[哈希比对](build/compat-v2/checks.csv)显示，八份可执行文件与初版对应结果完全一致。对于容易预测的像素选择、已含 CMOV 的 `-O2` 像素程序、[`llvm-cxxfilt`](build/experiment-cxxfilt/summary.json) 和[发行版 libpng](build/experiment-pngtest/hashes.txt)，关闭 BOLT 的命令行信息写入后，开关两组也分别生成相同的 ELF。

两个 LLVM 版本都通过了原有的 CMOV 测试和新增的两项测试。下表汇总了 BOLT 的全部 x86 回归测试。

| LLVM 源码 | 通过 | 环境不支持 | 预期失败 | 意外失败 |
| --- | ---: | ---: | ---: | ---: |
| [主线 `8967b2c`](build/main-8967b2c/final-x86-lit.log) | 386 | 2 | 1 | 0 |
| [开发基线 `llvmorg-23.1.6`](build/clang20-lit/final-x86.log) | 352 | 2 | 1 | 0 |

回归测试还依赖生成测试输入的编译器。开发基线用 [Clang 20.1.8](build/clang20-lit/toolchain.txt) 生成输入，避免 Clang 14 的分离调试文件名与 DWARF 用例预期不一致。主线工具由 Clang 20.1.8 以 `-O1` 和断言模式构建，全套回归用 Clang 23.1.6 生成输入。[主线构建与测试配置](build/main-8967b2c/toolchain-and-tests.txt)

## 交付与复现

### 使用提交包验证改写

在 x86-64 Linux 主机上，按[容器说明](container/README.md)加载主线镜像并运行默认命令，即可离线验证十组负载。[Docker 输出](build/delivery/project1-check-2026-12-10/docker.log)和[隔离回放结果](build/delivery/project1-check-2026-12-10/oci-replay.log)都显示十组通过。若想直接查看像素混合函数的指令变化，在解压后的本文档所在目录运行以下命令。

```bash
bin=build/main-8967b2c/obj/bin
inputs=build/blend-round2
out=$(mktemp -d)
"$bin/llvm-bolt" "$inputs/blend-Og.original" --data "$inputs/Og-shuffled.fdata" \
  --funcs=blend_pixel --cmov-conversion --cmov-conversion-diamond \
  --verify-cfg --lite=0 --bolt-info=false -v=2 -o "$out/blend"
"$bin/llvm-objdump" -d --disassemble-symbols=blend_pixel "$out/blend"
```

将反汇编与[关闭优化时的指令](build/main-8967b2c/blend/Og-shuffled.off.asm)对照，原来的 `jae` 和两路赋值变成了 `movl` 与 `cmovael`。将采样文件换为 `Og-runs.fdata`，同一位置会保留跳转。两组性能测试及 PNG 读写的计时命令见[实验报告](experiment-report.md)。

### 从源码构建并运行测试

本仓库的功能分支已经包含补丁。如使用干净的 LLVM 源码，在源码根目录先运行 `git apply --check /实际路径/cmov-diamond.patch`，再运行 `git apply /实际路径/cmov-diamond.patch`。主线的具体配置见[构建脚本](build/main-8967b2c/build-main.sh)。

下面的命令从本仓库根目录运行，按开发基线的配置构建 BOLT。需要 GCC、Clang、CMake、Ninja、Python 3.11 或更高版本及 GNU Binutils。原生语义测试会调用完整 LLVM 源码树中的 `bolt/test/link_fdata.py`。

```bash
p="$PWD/ccfa-workfiles/ideas/bolt-diamond-cmov"
work=$(mktemp -d "$p/build/replay.XXXXXXXX")
b="$work/llvm-x86"
cmake -G Ninja -S llvm -B "$b" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ \
  -DLLVM_ENABLE_PROJECTS='bolt;lld' -DLLVM_TARGETS_TO_BUILD=X86 \
  -DLLVM_ENABLE_ASSERTIONS=ON -DLLVM_PARALLEL_LINK_JOBS=1 \
  -DLLVM_INCLUDE_TESTS=ON -DLLVM_INCLUDE_EXAMPLES=OFF \
  -DLLVM_INCLUDE_BENCHMARKS=OFF -DBOLT_CLANG_EXE="$(command -v clang)"
ninja -C "$b" -j 4 bolt-test-depends
"$b/bin/llvm-lit" -v --filter='^BOLT :: X86/cmov-conversion.*\.s$' "$b/tools/bolt/test"
python3 "$p/benchmark/verify_conditions.py" --bolt "$b/bin/llvm-bolt" \
  --out "$work/conditions"
```

### 对照两个实现版本

以下命令接着上面的构建步骤执行。将 `v1` 设为解压后初版工具的实际路径。下例假设提交包和源码共用同一个实验目录。也可以在另一份干净的 `llvmorg-23.1.6` 源码上单独应用[初版补丁](build/revision1/cmov-diamond.patch)后构建，再把下面的 `v1` 改为生成的工具路径。用本机允许绑定的逻辑 CPU 编号替换示例中的 `8`。采样需要 `taskset` 和能访问用户态硬件计数器与近期分支记录（LBR）的 `perf`。

```bash
cpu=8
v1="$p/build/revision1/bin/llvm-bolt"
python3 "$p/benchmark/verify_conditions.py" --bolt "$b/bin/llvm-bolt" \
  --prior-bolt "$v1" --out "$work/conditions-v1-v2"
python3 "$p/benchmark/run_blend.py" --tools "$b/bin" --v1 "$v1" \
  --v2 "$b/bin/llvm-bolt" --cpu "$cpu" --blocks 24 --out "$work/blend"
```

[像素混合脚本](benchmark/run_blend.py)默认重新采样。使用相同编译环境时，可以加上 `--profiles /提交包中的路径/build/blend-round2` 复用采样文件。脚本会核对输入 ELF 与采样文件的哈希。此时还可加 `--timer wall` 在没有硬件计数器的主机上测量墙钟时间。

要重新采集 64 位负载和两个应用对照的数据，可在同一终端继续执行。[`llvm-cxxfilt` 脚本](benchmark/cxxfilt.py)会从构建目录生成测试程序及符号输入。[PNG 脚本](benchmark/pngtest.sh)使用 Ubuntu 的 `libpng-dev`、`zlib1g-dev` 和仓库中的 LLVM 文档插图。

```bash
python3 "$p/benchmark/run.py" --bolt-bin "$b/bin" --out "$work/select" \
  --cpu "$cpu" --pairs 24 --rounds 128
for stage in prepare compare; do
  python3 "$p/benchmark/cxxfilt.py" "$stage" --build "$b" --cpu "$cpu" \
    --previous-bolt "$v1" --out "$work/cxxfilt"
  bash "$p/benchmark/pngtest.sh" "$stage" "$work/pngtest" "$b/bin" "$v1" "$cpu"
done
```
