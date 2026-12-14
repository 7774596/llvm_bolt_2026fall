# LLVM BOLT 完整菱形 CMOV 改动报告

更新于 2026-11-30。开发基线固定为 `llvmorg-23.1.6`，提交 `5b10d2d74929eae78912771222c9855af97496f4`。最终版扩展了 x86-64 ELF 中的寄存器值选择，修复了第一版双指令改写的栈回溯问题。GCC 12.3 以 `-Og` 编译的纯 C 像素混合负载，在乱序输入上从第一版的 104.07 ms 降到 30.11 ms。同一源码以 `-O2` 编译时已含 CMOV，三个对照版本生成相同的 ELF。未经修改的 libpng 编码器也实际命中了一处转换，固定基线的完整 PNG 往返用时下降 0.39%，主线快照测得下降 0.25%，主线用时区间包含零。[最终原始数据](build/blend-final/measurements.csv) · [统计与二进制哈希](build/blend-final/summary.json)

**上游对照。** 2026-11-30 核对的上游 `main` 为 `8967b2cf0f306f1cbcc6fe22223fd40447972fc3`。其 CMOV pass 要求一个后继直接到另一个后继，只覆盖三角形。核对 BOLT 的 pass 列表、51 个 pass 源文件及 x86 指令构造后，在检查范围内未发现同等的完整菱形转换。同一份提交 patch 已在该快照和固定基线上通过应用检查、独立编译并完成正确性及性能验证。[上游实现](https://github.com/llvm/llvm-project/blob/8967b2cf0f306f1cbcc6fe22223fd40447972fc3/bolt/lib/Passes/CMOVConversion.cpp#L64-L91) · [本地核对记录](build/upstream-check/review.md)

## 实现和适用条件

程序遇到“条件成立选 A，否则选 B”时，可以让 CPU 跳转去执行对应赋值，也可以让 CPU 根据条件标志直接选择寄存器值。BOLT 读入分支采样，找到两条路径分别给同一个目的寄存器赋值、随后汇合的代码。只有两条边都有有效计数、合计至少 1,000、至少有一次观测失预测且估计失预测率达到 15% 时，才按下表替换跳转。选项 `--cmov-conversion-diamond` 默认关闭，和既有的 `--cmov-conversion` 一起使用。两个门槛分别可用 `--cmov-conversion-diamond-min-branch-count` 和 `--cmov-conversion-diamond-misprediction-threshold` 调节。全部实测使用默认门槛。

| 两臂的赋值 | 新版发出的选择指令 |
| --- | --- |
| 两个不同来源，均与目的寄存器不同 | 一条 MOV 写默认值，再用 CMOV 在原条件成立时覆盖 |
| 一臂把目的寄存器复制给自己 | 一条 CMOV。必要时反转原条件，避免在取值前覆盖目的寄存器 |
| 两臂从同一个其他寄存器取值 | 一条 MOV |
| 两臂都是自拷贝 | 64 位消除两次拷贝。32 位保留一次 MOV，按 x86-64 语义清零高 32 位 |

两臂须同为 32 位或同为 64 位的寄存器 MOV，并写同一目标。转换保留 EFLAGS。第一版支持 64 位且要求每臂的源和目的不同。两版均检查控制流、重定位、分支 profile、单入口分支臂、同一汇合点和片段等条件。混合位宽、写 ESP/RSP、访存、带异常处理范围或跳转表等情形会跳过。新版还显式排除 Linux 内核镜像。[实现](../../../bolt/lib/Passes/CMOVConversion.cpp) · [匹配与跳过的汇编用例](../../../bolt/test/X86/cmov-conversion-diamond.s)

**栈回溯修复。** 双指令写法会让目的寄存器短暂持有默认值。如果异步调试器恰在两条指令之间停下，而展开规则依赖该寄存器，程序继续执行能得到正确数值，调试器却可能找不到调用者。新版在发出这种双指令序列前检查帧指针、调用约定保留寄存器，以及 CIE/FDE 展开规则引用的寄存器。遇到不能判定的展开表达式就保留原跳转。单条指令没有这个中间状态。对同一测试程序，GDB 在第一版停于该窗口后回溯失败，最终版在对应路径成功回溯至 `_start`。[CFI 回归用例](../../../bolt/test/X86/cmov-conversion-diamond-cfi.s) · [第一版 GDB 记录](build/conditions-v2/async-unwind/v1.gdb.log) · [最终版 GDB 记录](build/conditions-v2/async-unwind/v2.gdb.log)

## 新增性能实验

负载使用两个方向的梯度决定给哪个像素样本分配 3/4 权重。目标函数为纯 C，驱动逐像素与独立算式校验。只切换目标函数的 GCC 编译等级，驱动始终用 `-O2`。GCC 的 `-Og` 自然生成一个 32 位完整菱形，`-O2` 已生成 CMOV。重写时用 `--funcs=blend_pixel` 隔离该函数。三组共用同一个输入 ELF 和同一实采 LBR profile，off 为最终版关闭菱形选项，v1 为归档第一版开启，v2 为最终版开启。[纯 C 目标函数](benchmark/blend.c) · [输入与校验](benchmark/blend_driver.c) · [实验脚本](benchmark/run_blend.py)

Intel Xeon Platinum 8558，逻辑 CPU 8，宿主机未独占。每轮 262,144 个像素，真假各半。乱序输入打乱真假顺序，连续段的同值长度为 1,024。训练种子为 314159265，训练 1,024 轮；测试每次 64 轮，24 个独立于训练的种子从 271828183 递增。每种工况预热后三组使用相同的测试输入，六种运行次序各重复四次。四种工况共 96 个三元组、288 次计时，均通过结果校验。进程级用时包含初始化和校验。相对变化逐组三元组配对计算，中位数的 95% 区间来自 5,000 次 bootstrap。

| 编译 | 训练 → 测试 | off / v1 / v2 中位用时（ms） | v2 相对 v1 的配对用时变化与 95% 区间 | v2 相对 off |
| --- | --- | ---: | ---: | ---: |
| `-Og` | 乱序 → 乱序 | 103.78 / 104.07 / 30.11 | −71.03% [−71.44%, −69.87%] | −70.84% |
| `-Og` | 乱序 → 连续段 | 28.82 / 29.01 / 28.50 | −2.08% [−4.77%, +0.61%] | −0.91% |
| `-Og` | 连续段 → 连续段 | 29.57 / 30.01 / 29.36 | −1.65% [−4.58%, +1.41%] | −2.13% |
| `-O2` | 乱序 → 乱序 | 30.55 / 29.99 / 30.67 | +0.92% [−1.07%, +4.54%] | −0.05% |

乱序 `-Og` 训练中观测到 6,819 次失预测，目标分支合计边计数 25,021，新版转换 1/1。测试阶段整个进程相对 v1 的 cycles 下降 69.98%，instructions 下降 2.64%，branches 下降 32.63%，branch misses 下降 96.87%。连续段训练仅有 6/7,025 次失预测，转换 0/1。连续段训练和 `-O2` 两个工况各自的 off、v1、v2 输出 ELF 逐字节相同。乱序训练后换成连续段测试，程序仍执行 CMOV，此时区间包含零。[采样、编译参数与 profile](build/blend-round2) · [最终反汇编与全部指标](build/blend-final)

## libpng 实际命中与端到端收益

使用未经修改的上游 libpng 1.6.37（提交 `a40189cf881e9f0db80511c382292a5604c3c3d1`）编译整套库和随附的 `pngtest`，分别使用 GCC 12.3 的 `-Og` 与 `-O2`。在 `-Og` 下，编码时的 `png_setup_paeth_row` 根据相邻像素为当前像素选择预测值。真实照片训练在一个完整菱形处留下 611 次已观测失预测、2,579 次边计数（23.69%）。同一原始 ELF 和 profile 下，第一版转换 0 处，最终版在固定基线和主线快照上均转换 1 处；该函数的 CMOV 从 4 条增至 5 条。重写覆盖整程序。以 `-O2` 编译整库时没有合格候选，每个 BOLT 版本各自的开关两组输出 ELF 均逐字节一致。[上游函数](https://github.com/pnggroup/libpng/blob/a40189cf881e9f0db80511c382292a5604c3c3d1/pngwutil.c#L2445-L2503) · [构建与真实采样脚本](benchmark/prepare_png.sh) · [主线改写证据](build/main-8967b2c/evidence/summary.json)

训练使用 scikit-image 0.25.0 的 `grass.png` 和 `camera.png`，各输入 30 次。测试用留出的 `coins.png` 和 `brick.png`。四张图的内容哈希已归档；准备时发现未改动的 pngtest 拒绝另一张备选图片的 ICC profile，训练选用可通过原程序检查的图片。两版各测 48 对，AB/BA 各半，并平衡两张测试图的读入顺序。每个计时进程完成八次 PNG 读入、解码、重新编码和写出；程序和文件预热，输出写在同一文件系统。逐图检查原程序重编码前后的解码像素，每份 BOLT 输出 PNG 与原程序对应的重编码结果逐字节一致。[原图与许可证](build/experiment-libpng-source/photos) · [端到端测量脚本](benchmark/png_paeth.py)

| BOLT 基线，`-Og` 整库 | off → on 用时中位数 | 配对用时变化与 95% 区间 | Cycles | Instructions | Branches | Branch misses |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 固定版本 23.1.6 | 212.51 → 212.08 ms | −0.39% [−0.64%, −0.15%] | −0.32% | +0.013% | −0.34% | −1.38% |
| 主线快照 `8967b2c` | 212.90 → 211.73 ms | −0.25% [−0.57%, +0.09%] | −0.32% | +0.013% | −0.34% | −1.39% |

两个独立 BOLT 构建都减少了整个 PNG 进程的分支失预测和 cycles。目标仅为编码器中的一处分支，解码、zlib 压缩和文件操作也计入总时间。固定版本测得小幅端到端收益；主线快照的墙钟数据同时容许小幅收益或回退。每组各有 96 条原始记录。[固定版 CSV](build/paeth-tag/measurements.csv) · [固定版汇总](build/paeth-tag/summary.json) · [主线 CSV](build/main-8967b2c/paeth/measurements.csv) · [主线汇总](build/main-8967b2c/paeth/summary.json)

## 真实应用与回归

| 验证对象 | 输入 | 最终结果 |
| --- | --- | --- |
| LLVM 自带的 `llvm-cxxfilt` | 从 `lld` 取 94,008 个不同 C++ 符号，各输入 32 次训练。测试取 `llc` 的另 20,000 个符号，训练与测试无交集 | v1、v2 均有 0 个合格候选。off、v1、v2 的完整 ELF 相同，三组和原始工具的全部解码输出相同。[可复现脚本](benchmark/cxxfilt.py) · [哈希与计数](build/experiment-cxxfilt/summary.json) |
| Ubuntu 的 libpng `pngtest` | 上游示例源码以 `-O2` 编译并静态链接发行版 libpng16、zlib。用两张 LLVM 文档插图各往返 48 次训练，另两张插图留出测试 | v1、v2 均有 0 个合格候选。off、v1、v2 的完整 ELF 相同，两张输出 PNG 与原始程序的输出均逐字节一致。[可复现脚本](benchmark/pngtest.sh) · [ELF 与图片哈希](build/experiment-pngtest/hashes.txt) |
| 全部 16 种 x86 条件码 | 32/64 位 × 5 种寄存器组合 × 16 条件，共 160 个函数；每个函数 64 组输入，覆盖两种分支结果，并在输入寄存器高半部放置非零值 | 原程序、off、v1、v2 各 10,240 组完整 RAX 和六个算术标志位均符合独立计算。v1 转换 32 个函数，v2 转换 160 个。[生成器与校验](benchmark/verify_conditions.py) · [结果](build/conditions-v2/summary.json) |
| 首轮标量与列投影 | 4 份归档 profile，各重写 off/on | 8 个最终 ELF 全部与首轮实际文件及记录的哈希一致。下方的首轮计时保留其原测量日期。[逐项对照](build/compat-v2/checks.csv) |
| BOLT x86 lit 套件 | 最终工具配独立 Clang 20.1.8，原 CMOV、两个新测试和 DWARF 单项均通过 | 355 项中 352 项通过、1 项预期失败、2 项不支持、0 项意外失败。Clang 20 修正了首轮 Clang 14 创建的 DWO 文件名与 DWARF 用例预期不符的问题。[最终日志](build/clang20-lit/final-x86.log) · [隔离工具链与命令](build/clang20-lit/toolchain.txt) |

应用实验整程序开启 BOLT。两个真实程序的训练分别采到 21,280 和 15,560 个 LBR 样本；各有 100/1,126 和 83/575 个函数具有非空执行 profile。本结果支持这两组输入上的功能与跳过行为。另有上一节的源码版 libpng 实际命中。所有收益数据均来自同一款 CPU。不同输入、编译器代码形状、微架构及训练与运行分布偏移都会影响收益。[符号解码采样日志](build/experiment-cxxfilt/aggregate.log) · [图像回放采样日志](build/experiment-pngtest/aggregate.log)

## 主线快照验证

从官方源码归档独立构建 `8967b2cf0f306f1cbcc6fe22223fd40447972fc3`，工具报告 LLVM `24.0.0git`。归档中的 Git 提交标识、补丁 SHA 和成品版本均已核对。Clang 20.1.8 以 `-O1` 加断言编译 BOLT，性能计时对象是它重写的目标 ELF。最终全套回归独立编译同一提交的 BOLT 运行库，并用 Clang 23.1.6 生成测试输入。389 项 x86 lit 中 386 项通过、2 项不支持、1 项预期失败、0 意外失败。160 个函数的原生语义检查和两类真实应用的输出检查均已在这份主线二进制上重放。[构建来源与工具版本](build/main-8967b2c/toolchain-and-tests.txt) · [全套日志](build/main-8967b2c/final-x86-lit.log) · [语义回放清单](build/main-8967b2c/evidence/summary.json)

主线像素混合使用同一输入 ELF、同一实采 profile 和默认阈值，只切换主线工具的菱形选项。每种工况交替运行 24 对，四种工况 192 次。乱序 `-Og` 的 off/on 用时中位数为 104.13 / 30.10 ms，配对变化为 −71.34%（95% 区间 −71.95% 至 −70.70%）。乱序训练后改测连续段为 −3.36% [−4.92%, −1.49%]。连续段训练及 `-O2` 各自都生成逐字节相同的 ELF。[主线像素实验 CSV](build/main-8967b2c/blend/measurements.csv) · [全部指标与哈希](build/main-8967b2c/blend/summary.json)

## 交付与复现

- [最终代码 patch](cmov-diamond.patch) 包含 pass、头文件和两个 lit 测试，4 个文件、578 行新增。已从冻结提交提取原文件，应用 patch 并逐文件对照工作树。patch SHA-256 为 `5a4cea7605a49f0b2ed349e554cd722887415282f1b6b4baf3da8b41e1168349`。[第一版对照 patch](build/revision1/cmov-diamond.patch)
- [固定版本镜像](build/delivery/bolt-diamond-amd64.tar) 标签为 `bolt-diamond:23.1.6-v2`，[主线快照镜像](build/main-8967b2c/delivery/bolt-diamond-amd64.tar) 标签为 `bolt-diamond:main-8967b2c`，均为 linux/amd64。内含最终版 BOLT、测试程序、真实采集的 profile 与回放脚本，可离线验证。从归档回读后在独立用户、网络和进程命名空间中执行，两份归档各 10/10 组通过，包含真实 libpng 命中和跳过两组。11 月 30 日宿主机 Docker socket 权限不足。12 月 10 日，主线镜像在临时私有 Docker daemon 中完成加载和十组回放。[当次 Docker 记录](build/delivery/project1-check-2026-12-10/docker.log) [镜像说明与本地构建方法](container/README.md) · [镜像校验文件](build/delivery/SHA256SUMS) · [固定版回放日志](build/delivery/replay.log) · [主线回放日志](build/main-8967b2c/delivery/replay.log)
- [最终 llvm-bolt](build/llvm-x86/bin/llvm-bolt) 的 SHA-256 为 `0d1be8084a38436c2cbaa6b98ad069c7b0b27a32a5b15060f05bff91420f8e67`。开启断言，构建参数见下方首轮配置，两版共享固定基线。

在有 Docker 的 x86-64 Linux 机器上，从本项目实验目录运行以下命令。

```bash
(cd build/delivery && sha256sum -c SHA256SUMS)
docker load -i build/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:23.1.6-v2
(cd build/main-8967b2c/delivery && sha256sum -c SHA256SUMS)
docker load -i build/main-8967b2c/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:main-8967b2c
```

在本机从仓库根目录复跑以下命令。性能脚本需要 Python 3.11+、GCC、taskset 和支持用户态计数器的 perf；去掉 `--profiles` 会重新采集 LBR。若只重放归档 profile 且无 PMU，可加 `--timer wall` 取得墙钟时间。复现应用时应在新目录先执行 `prepare` 再执行 `compare`。在新检出上复建第一版时，在单独的冻结基线上应用第一版 patch 并使用相同构建参数。

```bash
p=ccfa-workfiles/ideas/bolt-diamond-cmov
b="$p/build/llvm-x86"
v1="$p/build/revision1/bin/llvm-bolt"
python3 "$p/benchmark/run_blend.py" --tools "$b/bin" --v1 "$v1" --v2 "$b/bin/llvm-bolt" \
  --cpu 8 --blocks 24 --profiles "$p/build/blend-round2" --out "$p/build/replay-blend"
python3 "$p/benchmark/verify_conditions.py" --bolt "$b/bin/llvm-bolt" \
  --prior-bolt "$v1" --out "$p/build/replay-conditions"
for stage in prepare compare; do
  python3 "$p/benchmark/cxxfilt.py" "$stage" --build "$b" --cpu 8 \
    --previous-bolt "$v1" --out "$p/build/replay-cxxfilt"
  "$p/benchmark/pngtest.sh" "$stage" "$p/build/replay-pngtest" "$b/bin" "$v1" 8
done
```

PNG 实验需要 Pillow、CMake、Ninja，以及宿主机的 zlib 开发库。下面使用归档的输入、profile 和原图进行新的配对测量。重新从源码构建负载并采样时，`benchmark/prepare_png.sh` 的参数依次为新输出目录、LLVM 工具目录、第一版 llvm-bolt、照片目录及 CPU 号；源码下载后先核对固定的 SHA-256。

```bash
p=ccfa-workfiles/ideas/bolt-diamond-cmov
inputs="$p/build/experiment-libpng-source"
m="$p/build/main-8967b2c"
python3 "$p/benchmark/png_paeth.py" --bolt "$p/build/llvm-x86/bin/llvm-bolt" \
  --profiles "$inputs" --photos "$inputs/photos" --out "$p/build/replay-paeth-tag" --cpu 8
python3 "$p/benchmark/png_paeth.py" --bolt "$m/obj/bin/llvm-bolt" \
  --profiles "$inputs" --photos "$inputs/photos" --out "$m/replay-paeth" --cpu 8
python3 "$p/benchmark/run_blend.py" --tools "$m/obj/bin" --v2 "$m/obj/bin/llvm-bolt" \
  --profiles "$p/build/blend-round2" --out "$m/replay-blend" --cpu 8 --blocks 24
```

## 第一版原始记录 · 2026-11-28

以下配置、结果及验收状态记录第一版完成时的情况。最终版的验收以上文为准。

记录日期 2026-11-28。开发基线为 `llvmorg-23.1.6`，提交 `5b10d2d74929eae78912771222c9855af97496f4`。本次实现了默认关闭的 `--cmov-conversion-diamond`，在有重定位信息和有效分支 profile 的 x86-64 ELF 中，把符合条件的完整菱形改写为 `MOV + CMOV`。

首轮宿主机 CPU 实验中，难预测的标量选择和合成列投影的配对用时分别下降 74.79% 和 80.13%。容易预测的两种工况均跳过转换，开关两组生成的 ELF 在各自工况下逐字节相同。全部 144 个测量对的输出一致。这组结果覆盖两种受控负载和一个 CPU 型号。

### 改动范围

| 文件 | 改动 |
| --- | --- |
| [CMOVConversion.cpp](../../../bolt/lib/Passes/CMOVConversion.cpp) | 增加开关、完整菱形匹配、profile 门槛、指令改写、CFG 更新和统计日志 |
| [CMOVConversion.h](../../../bolt/include/bolt/Passes/CMOVConversion.h) | 记录支持的形状，声明内部改写入口与菱形统计 |
| [cmov-conversion-diamond.s](../../../bolt/test/X86/cmov-conversion-diamond.s) | 增加确定性 profile 和 lit 用例，验证命中及跳过路径 |
| [select.S](benchmark/select.S)、[driver.c](benchmark/driver.c) | 提供标量选择和合成列投影负载、可控输入和结果校验 |
| [run.py](benchmark/run.py) | 编译输入 ELF、采集 LBR、重写、核对机器码、绑核计时并输出原始数据和统计量 |

代码 patch 包含前 3 个文件，共新增 268 行。原有三角形转换沿用原有选项和判断逻辑。[代码 patch](build/revision1/cmov-diamond.patch) · [初始设计与上游对照](design.md)

### 实现与正确性约束

原有 CMOV 路径处理一条边直接到汇合点、另一条边执行覆盖赋值的三角形。完整菱形的真假两臂各写一次同一目的寄存器。实现从 BOLT 已构建的控制流图（CFG）识别该结构，复用现有 x86 指令构造接口。

| 选项 | 默认值 | 用途 |
| --- | --- | --- |
| `--cmov-conversion-diamond` | 关闭 | 在 `--cmov-conversion` 启用时增加完整菱形转换 |
| `--cmov-conversion-diamond-min-branch-count` | 1,000 | 两条后继边的合计计数下限 |
| `--cmov-conversion-diamond-misprediction-threshold` | 15% | 已观测失预测数占两条边合计计数的下限 |

1. **函数筛选。** 复用现有 pass 对简单函数和有效 CFG 的筛选。菱形路径另外要求开启重定位模式、profile 与函数完全匹配且基于分支。函数级筛选跳过经过 profile 推断的函数，以及含异常处理范围、指向函数内部的数据重定位、跳转表或未知控制流的函数。
2. **结构检查。** 判断块有两个不同后继，两臂各只有一个前驱和一个后继，并指向同一汇合块。两臂与判断块、汇合块须在同一片段。每臂只接受一个 64 位通用寄存器到寄存器的 `MOV`，末尾可有一条直接跳向汇合块的本地无条件跳转。两臂写同一个目标寄存器，每臂的源和目的寄存器须不同。检查同时排除写栈指针、访存、动态分支、尾调用、分支臂入口和异常着陆点。函数含 CFI 时，判断块退出状态须与两臂及汇合块的入口状态一致。
3. **收益判断。** 两条边均须有正计数。已观测失预测数只累加有失预测记录的边，推断的 fall-through 边计数可以计入分母。候选还须至少有一次已观测的失预测。超过单边执行计数的失预测数、缺失计数和溢出都会使候选跳过。
4. **指令替换和 CFG 更新。** 分析原条件跳转并核对它的目标与 CFG 后继。用非跳转臂的移动指令写入默认值，再用原条件码和跳转臂的移动指令构造 `CMOVcc`。两条指令保留条件标志。构造成功后删除原判断块的跳转，以一条计数为两边合计、失预测字段标为推断的边直连原汇合块。两臂标记为无效并由现有清理移除。后续分支修复根据实际布局生成必要的跳转。
5. **统计。** `CMOVDiamond` 单独报告通过结构检查并具有可用边计数的候选数、转换数、覆盖的边计数和观测失预测数。`static 1/1` 表示一个进入统计的候选被转换，`0/1` 表示一个候选未转换。

两臂都只读取已有寄存器值。普通移动先写入非跳转臂的结果，条件移动只在原跳转条件成立时覆盖它，因此汇合块读到的值与两条原路径一致。源和目的寄存器不同这一限制避免默认写入覆盖后续 CMOV 的源值。[改写实现](../../../bolt/lib/Passes/CMOVConversion.cpp)

### 功能与回归验证

- **新增 lit。** 用手工 `.fdata` 固定分支计数。关闭菱形选项时，热点用例保留原条件跳转。打开时检查默认 `movq`、与原条件相符的 `cmovneq` 及后续返回。低失预测、小样本、内存源、源目标别名、不同目的寄存器、额外前驱和无 profile 的用例均保留条件跳转。两组重写均启用 `--verify-cfg`。[测试源码](../../../bolt/test/X86/cmov-conversion-diamond.s)
- **回归。** 新旧两项 CMOV 用例通过。X86 lit 扩测有 350 项通过、2 项不支持、1 项预期失败、1 项失败。失败用例 `dwarf4-dwp-x86.s` 在执行 BOLT 前由 `llvm-dwp` 报告 `main.exe-main.dwo` 缺失。[CMOV 日志](build/llvm-x86/diamond-lit.log) · [X86 日志](build/llvm-x86/diamond-x86-lit.log) · [失败详情](build/llvm-x86/diamond-dwarf4-lit.log)
- **真实 profile 和输出校验。** 两种乱序负载的目标跳转均被替换为 CMOV。两种连续段负载中目标函数保留分支，且完整输出 ELF 的 SHA-256 在各自工况下相同。288 次计时运行均通过负载自身校验，配对输出也一致。[反汇编与重写日志](build/experiment) · [原始测量数据](build/experiment/measurements.csv)

### 测量方法

宿主机为 Ubuntu 22.04.5 x86-64，Linux 6.8.0-65-generic，Intel Xeon Platinum 8558。通过 `taskset` 固定到逻辑 CPU 8，机器未独占。BOLT 为 X86-only Release 加断言构建，使用 GCC 12.3。记录工具为 `perf` 6.8.12。全程使用 CPU。

标量负载对每个元素调用一次汇编选择函数。列投影把选择动作放在汇编循环内，每次从两列读取候选值，再写出选中的值。每轮含 262,144 个元素。两种输入的真假均各占一半，乱序组打乱顺序，连续段组的同值段长度为 1,024。两个负载各对两种输入采集一份 profile。

- **采样。** 每份训练运行 512 轮，种子为 `314159265`。使用 `perf record -e cycles:u -j any,u -c 4099` 采集，再由 `perf2bolt` 生成 `.fdata`。
- **对照。** 两组使用同一个带重定位的原始 ELF、同一训练 profile 和同一已构建的 `llvm-bolt`。公共选项为 `--cmov-conversion --verify-cfg --lite=0 --bolt-info=false -v=2`，实验组额外开启菱形开关。两组均禁用包含命令行的 `.note.bolt_info`，以便直接比较跳过用例的 ELF。
- **计时。** 每种工况 24 对，每对给两组相同的独立测试种子，从 `271828183` 递增。每次运行 128 轮，各工况先预热两组，随后交替改变运行顺序。进程级用时包括输入准备和结果校验。硬件计数为用户态 cycles、instructions、branches 和 branch misses。
- **统计。** 用时列给出各组运行的中位数。相对变化先逐对计算实验组除以基线，再将比值中位数减去 1 并换算为百分比。用时 95% 区间通过对配对比值做 5,000 次 bootstrap 获得。

### 训练 profile 与性能结果

| 负载 | 训练输入 | LBR 样本 | 目标分支边计数 | 已观测失预测 | 估计失预测率 | 转换 |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| 标量选择 | 乱序 | 1,471 | 11,541 | 3,369 | 29.192% | 是 |
| 标量选择 | 连续段 | 386 | 2,944 | 2 | 0.068% | 跳过 |
| 列投影 | 乱序 | 1,508 | 23,578 | 6,176 | 26.194% | 是 |
| 列投影 | 连续段 | 358 | 5,421 | 3 | 0.055% | 跳过 |

目标分支边计数来自 BOLT 对 LBR 数据的聚合，每个样本可以包含多个分支条目。性能表中的计数器来自测试阶段的整个进程。[训练与聚合日志](build/experiment)

| 负载 | 训练 → 测试 | 基线 → 实验组用时 | 配对用时变化 | 用时变化 95% 区间 |
| --- | --- | ---: | ---: | ---: |
| 标量选择 | 乱序 → 乱序 | 195.17 → 49.14 ms | −74.79% | [−74.88%, −74.65%] |
| 列投影 | 乱序 → 乱序 | 176.76 → 34.96 ms | −80.13% | [−80.30%, −80.06%] |
| 标量选择 | 连续段 → 连续段 | 59.84 → 59.68 ms | −0.45% | [−0.93%, +0.22%] |
| 列投影 | 连续段 → 连续段 | 33.01 → 32.94 ms | −0.40% | [−1.52%, +0.72%] |
| 标量选择 | 乱序 → 连续段 | 59.66 → 48.19 ms | −19.18% | [−19.92%, −18.34%] |
| 列投影 | 乱序 → 连续段 | 32.74 → 32.98 ms | +0.18% | [−0.42%, +1.12%] |

| 负载 | 训练 → 测试 | Cycles | Instructions | Branches | Branch misses |
| --- | --- | ---: | ---: | ---: | ---: |
| 标量选择 | 乱序 → 乱序 | −75.37% | −3.88% | −33.21% | −99.99% |
| 列投影 | 乱序 → 乱序 | −81.06% | −5.01% | −58.95% | −99.21% |
| 标量选择 | 连续段 → 连续段 | +0.03% | 0.00% | 0.00% | −0.03% |
| 列投影 | 连续段 → 连续段 | 0.00% | 0.00% | 0.00% | +0.06% |
| 标量选择 | 乱序 → 连续段 | −19.49% | −3.92% | −33.27% | −93.52% |
| 列投影 | 乱序 → 连续段 | +0.04% | −5.09% | −59.13% | −91.23% |

乱序输入下，目标跳转消除后，两个负载的进程级分支数、失预测数和 cycles 同时下降。连续段输入的训练 profile 中失预测率低于 0.1%，开关生成的 ELF 一致。用乱序 profile 优化后再运行连续段输入时，列投影用时区间横跨零，现有测量仍允许约 1.12% 的用时回退。[测量汇总与 SHA-256](build/experiment/summary.json)

### 复现与验收状态

在固定基线的干净检出上，先执行 `git apply --check /path/to/cmov-diamond.patch`，再用 `git apply /path/to/cmov-diamond.patch` 应用补丁。当前项目已经包含补丁内容，可从仓库根目录直接构建和运行实验脚本。

```bash
report_dir=ccfa-workfiles/ideas/bolt-diamond-cmov
build="$report_dir/build/llvm-x86"
cmake -G Ninja -S llvm -B "$build" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_C_COMPILER=/usr/bin/gcc \
  -DCMAKE_CXX_COMPILER=/usr/bin/g++ -DLLVM_ENABLE_PROJECTS='bolt;lld' \
  -DLLVM_TARGETS_TO_BUILD=X86 -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_PARALLEL_LINK_JOBS=1 -DLLVM_INCLUDE_TESTS=ON \
  -DLLVM_INCLUDE_EXAMPLES=OFF -DLLVM_INCLUDE_BENCHMARKS=OFF \
  -DBOLT_CLANG_EXE=/usr/bin/clang
ninja -C "$build" -j 32 bolt-test-depends
"$build/bin/llvm-lit" -v --filter '^BOLT :: X86/cmov-conversion(-diamond)?\.s$' \
  "$build/tools/bolt/test"
python3 "$report_dir/benchmark/run.py" --bolt-bin "$build/bin" \
  --out "$report_dir/build/experiment-replay" --cpu 8 --pairs 24 --rounds 128
```

脚本需要 Python 3.11 或更高版本、`gcc`、`taskset` 和可访问 LBR 与用户态硬件计数器的 `perf`。异机运行时使用可绑的 CPU 编号。原始 CSV、JSON、四份 `.fdata`、原始 LBR 记录、重写二进制及反汇编均保存在 [首轮实验目录](build/experiment)。

| 验收项 | 状态 |
| --- | --- |
| 固定基线代码 patch | 已生成，`git apply --check` 通过 |
| 可用开关和正确性验证 | 已实现，新增与原有 CMOV lit 用例通过 |
| 性能验证 | 两种受控负载、单 CPU 型号。真实应用和跨微架构验证待补 |
| Docker 镜像 | 待构建和验收。此前宿主机 Docker socket 权限检查未通过 |
| 开发基线与验收主线 | 补丁和测量均基于固定 tag。若验收指定其他 `main` 提交，须在其上重放并复测 |

当前门槛依据离线训练 profile，输入分布变化后不会动态撤销转换。未命中的候选在改写 CFG 前返回。已经触发转换的二进制仍受运行时输入和处理器影响，尤其是 CMOV 对条件标志和两个输入的依赖。最终镜像可包含已采集的 profile 来复现 BOLT 重写，重新采集 LBR 和硬件计数仍取决于运行镜像的宿主机。
