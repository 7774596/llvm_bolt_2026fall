# LLVM BOLT 完整菱形 CMOV 材料索引

课程验收优先使用 2026-11-30 固定的主线快照 `8967b2cf0f306f1cbcc6fe22223fd40447972fc3`。原定开发基线是 `llvmorg-23.1.6`（`5b10d2d74929eae78912771222c9855af97496f4`）。两者使用同一份最终补丁，实验数据和二进制按版本单独存放。

## 下载与解压

在[交付文件目录](build/delivery/)中，第一行是本次提交包，其余版本保留供查阅。

| 文件名 | 适用场景 |
| --- | --- |
| `bolt-diamond-project1-final.tar.gz` · `project1-final.sha256` | **项目一提交包**，含署名设计文档、代码补丁、主线 Docker 镜像、一键测试脚本和实验数据。 |
| `bolt-diamond-project1-checked.tar.gz` · `project1-checked.sha256` | 项目一验收时的版本，保留含早期方案附录的设计文档。 |
| `bolt-diamond-submission-with-reports.tar.gz` · `submission-with-reports.sha256` | 11 月 30 日含独立实验报告的交付版本，保留当时的设计文档。 |
| `bolt-diamond-submission.tar.gz` · `submission.sha256` | 追溯先前交付的版本。内含设计文档、完整改动报告及对应证据。 |

把提交包和对应的校验文件放在同一目录，运行 `sha256sum -c project1-final.sha256`。解压后，按包根目录的 `README.md` 启动容器，用 `sha256sum -c SHA256SUMS` 验证包内材料。以下各表使用工作区和新版解压包共用的相对路径。

## 按交付项查找

| 要做的事 | 材料 |
| --- | --- |
| 理解优化针对的问题、合适的负载及触发条件 | [设计文档](design.md) 从像素混合讲解菱形分支的识别与改写，并对比热点循环和完整 PNG 读写的效果。 |
| 阅读本次实验与结论 | [实验报告](experiment-report.md) 集中说明负载、对照组、原始证据、性能结果和验证边界。 |
| 检查实现过程或从源码复现 | [完整改动报告](change-report.md) 涵盖最终实现、第一版记录、两套工具链和复跑命令。[最终代码 patch](cmov-diamond.patch) 可应用于上述两个提交。 |
| 用主线镜像验收 | [主线 Docker 归档](build/main-8967b2c/delivery/bolt-diamond-amd64.tar) · [镜像校验文件](build/main-8967b2c/delivery/SHA256SUMS) · [十组回放日志](build/main-8967b2c/delivery/replay.log) |
| 复核冻结版本 | [23.1.6 Docker 归档](build/delivery/bolt-diamond-amd64.tar) · [镜像校验文件](build/delivery/SHA256SUMS) · [十组回放日志](build/delivery/replay.log) |
| 在另一台机器上运行或重建镜像 | [镜像使用说明](container/README.md) · [构建及归档验证脚本](container/build.sh) · [镜像默认回放脚本](container/replay.sh)。两份镜像均已回读并隔离运行。12 月 10 日另做了[主线原生 Docker 验收](build/delivery/project1-check-2026-12-10/docker.log)，并在两个源码基线上[重新应用补丁、复跑 CMOV 测试](build/delivery/project1-check-2026-12-10/patch.log)。 |

## 上游对照、实现和工具版本

| 材料 | 可核对的内容 |
| --- | --- |
| [主线源码对照](build/upstream-check/review.md) · [原始 ref](build/upstream-check/refs-main.txt) · [命中记录](build/upstream-check/matches.txt) · [归档源码](build/upstream-check/sources/) | 主线三角形匹配条件、已注册 pass、逐文件查找范围和指定快照。当时查阅的源码有[校验清单](build/upstream-check/SHA256SUMS)。 |
| [源码获取脚本](build/upstream-check/snapshot.py) · [补丁检查脚本](build/upstream-check/check_patch.py) · [检查输出](build/upstream-check/apply-check.txt) | 可重查上述固定提交的匹配实现和 `git apply --check`。 |
| [pass 实现](../../../bolt/lib/Passes/CMOVConversion.cpp) · [头文件](../../../bolt/include/bolt/Passes/CMOVConversion.h) · [x86 指令构造器](../../../bolt/lib/Target/X86/X86MCPlusBuilder.cpp) | 新选项、CFG 和 profile 检查、32/64 位寄存器处理以及生成 MOV/CMOV 的路径。前两份文件属于最终补丁，第三份是复用的上游组件。 |
| [主线 BOLT](build/main-8967b2c/obj/bin/llvm-bolt) · [版本输出](build/main-8967b2c/llvm-bolt.version) · [编译工具哈希](build/main-8967b2c/tool-sha256.txt) · [冻结版 BOLT](build/llvm-x86/bin/llvm-bolt) | 两套最终工具。冻结版实验中 `off` 和 `v2` 使用同一可执行，只切换菱形选项。 |
| [第一版 BOLT](build/revision1/bin/llvm-bolt) · [第一版 patch](build/revision1/cmov-diamond.patch) | 三方比较中的 `v1`。它只处理较窄的 64 位模式，是新增覆盖范围和异步展开修复的历史对照。 |

## 性能实验与原始数据

CSV 的每一行是一次进程级测量。JSON 提供配对统计、置信区间或相关二进制哈希。`.perf.data` 保存训练时采集的 LBR 分支样本，`.fdata` 是 BOLT 重写直接使用的 profile。乱序、连续段和不同编译等级各有独立输入或 profile，表中列出它们的对应目录。

| 实验 | 负载及复现入口 | 读数和复核材料 |
| --- | --- | --- |
| 第一版 64 位标量选择与列投影，288 次测量 | [汇编负载](benchmark/select.S) · [输入及结果检查](benchmark/driver.c) · [训练与计时脚本](benchmark/run.py) | [原始 CSV](build/experiment/measurements.csv) · [汇总 JSON](build/experiment/summary.json) · [完整实验目录](build/experiment/)，含四份 LBR、fdata、输入 ELF、开关两侧的输出 ELF、反汇编和采样日志。 |
| 固定版本 32 位像素混合，三方对照共 288 次 | [纯 C 目标](benchmark/blend.c) · [逐像素校验驱动](benchmark/blend_driver.c) · [计时脚本](benchmark/run_blend.py) | [训练 ELF、LBR、fdata 及元数据](build/blend-round2/) · [正式 CSV](build/blend-final/measurements.csv) · [正式汇总](build/blend-final/summary.json) · [最终重写日志、ELF 与反汇编](build/blend-final/) |
| 主线 32 位像素混合，开关对照共 192 次 | 复用上一行的目标、驱动、训练输入与脚本，使用主线工具进行重写 | [主线 CSV](build/main-8967b2c/blend/measurements.csv) · [主线汇总](build/main-8967b2c/blend/summary.json) · [主线反汇编和重写日志](build/main-8967b2c/blend/) |
| 真实 libpng 1.6.37 的 Paeth 编码，固定版和主线各 48 对 | [上游源码归档](build/experiment-libpng-source/libpng.tar.gz) · [源码版本](build/experiment-libpng-source/tag.txt) · [训练及测试照片与出处](build/experiment-libpng-source/photos/SOURCES.txt) · [负载构建及采样](benchmark/prepare_png.sh) · [端到端计时](benchmark/png_paeth.py) | [命中的 -Og 输入、profile 及重写证据](build/experiment-libpng-source/Og/) · [跳过的 -O2 对照](build/experiment-libpng-source/O2/) · [固定版 CSV](build/paeth-tag/measurements.csv) 和[汇总](build/paeth-tag/summary.json) · [主线 CSV](build/main-8967b2c/paeth/measurements.csv) 和[汇总](build/main-8967b2c/paeth/summary.json) |

## 功能正确性、跳过与回归验证

| 验证对象 | 证据与复现入口 |
| --- | --- |
| 全部 16 种 x86 条件码、寄存器高位和标志位 | [生成器与独立校验](benchmark/verify_conditions.py) · [固定版结果](build/conditions-v2/summary.json) · [主线结果](build/main-8967b2c/evidence/conditions/summary.json)。每个被测程序运行 160 个函数、合计 10,240 组输入。 |
| 异步栈展开 | [CFI lit 用例](../../../bolt/test/X86/cmov-conversion-diamond-cfi.s) · [GDB 复现脚本](build/conditions-v2/async-unwind/replay.py) · [第一版回溯](build/conditions-v2/async-unwind/v1.gdb.log) · [最终版回溯](build/conditions-v2/async-unwind/v2.gdb.log) |
| 控制流形状、低失预测、样本不足、访存及其他跳过条件 | [既有三角形测试](../../../bolt/test/X86/cmov-conversion.s) · [新增完整菱形测试](../../../bolt/test/X86/cmov-conversion-diamond.s) · [首轮四份 profile 与最终版的逐 ELF 对照](build/compat-v2/checks.csv) · [对照脚本](build/compat-v2/replay.py) |
| 真实应用 `llvm-cxxfilt` 的跳过行为 | [重建、采样与比对脚本](benchmark/cxxfilt.py) · [训练/留出符号清单摘要](build/experiment-cxxfilt/corpus.json) · [ELF、标准输出哈希及命中数](build/experiment-cxxfilt/summary.json) · [符号语料、真实 LBR 和各版本解码输出](build/experiment-cxxfilt/) |
| Ubuntu 发行版编译的 libpng `pngtest` 的跳过行为 | [构建与图像往返脚本](benchmark/pngtest.sh) · [实验目录](build/experiment-pngtest/) · [ELF 与所有输出 PNG 的哈希](build/experiment-pngtest/hashes.txt)。这组使用发行版静态库；上表 Paeth 实验从指定提交分别编译整库。 |
| 主线整套功能回放 | [回放脚本](build/main-8967b2c/replay.py) · [总结果](build/main-8967b2c/evidence/summary.json) · [逐负载重写、反汇编及程序输出证据](build/main-8967b2c/evidence/) |
| BOLT X86 lit 全套 | [固定版本最终日志](build/clang20-lit/final-x86.log)，355 项中 352 项通过；[主线最终日志](build/main-8967b2c/final-x86-lit.log)，389 项中 386 项通过。两个版本均有 2 项不受支持和 1 项预期失败。[固定版工具链与运行命令](build/clang20-lit/toolchain.txt) · [主线工具链与运行库说明](build/main-8967b2c/toolchain-and-tests.txt) · [主线运行脚本](build/main-8967b2c/test-main-x86.sh) |

## 环境、复现与历次记录

- **选题和环境。** 可核对[优化设计](design.md)、[首次 CMOV 测试](build/llvm-x86/cmov-lit.log)、[首次 perf2bolt 聚合](build/llvm-x86/perf2bolt-smoke.log)和[基线重写输出](build/llvm-x86/rewrite-smoke.log)。
- **2026-11-28，工作区迁移和首轮实现。** 迁移后重新配置 CMake 并重跑既有 CMOV 测试，见[迁移配置日志](build/llvm-x86/relocation-configure.log)和[迁移后测试](build/llvm-x86/relocation-cmov-lit.log)。第一版改动记录、性能统计与当时的验收状态保存在[完整改动报告](change-report.md)。对应的[CMOV 单项日志](build/llvm-x86/diamond-lit.log)、[原 X86 套件日志](build/llvm-x86/diamond-x86-lit.log)和[DWARF 失败详情](build/llvm-x86/diamond-dwarf4-lit.log)可用于追溯首轮工具链与最终结果的差异。
- **2026-11-30，主线构建和最终验证。** [源码提交与下载哈希](build/main-8967b2c/source-commit.txt)、[补丁应用记录](build/main-8967b2c/patched-source.log)、[主线构建脚本](build/main-8967b2c/build-main.sh)、[构建日志](build/main-8967b2c/build.log)和[运行库哈希](build/main-8967b2c/runtime.sha256)可核对版本和环境。[完整改动报告](change-report.md)给出冻结版构建、各类性能实验及功能检查的复现入口。
- **工作区与解压包。** 提交包保留上述文档、脚本、二进制、记录及源码引用的相对路径。工作区另存完整 LLVM 检出、CMake/Ninja 构建树、工具链 sysroot、源码解包目录和开发阶段的试跑。需要重新编译整套 LLVM 或运行全套 lit 时，按[主线工具链说明](build/main-8967b2c/toolchain-and-tests.txt)或[冻结版配置](change-report.md)准备对应的完整源码。使用[镜像回放](container/README.md)只需导入目标版本镜像和运行默认命令。
