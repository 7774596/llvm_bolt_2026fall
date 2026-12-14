# LLVM BOLT 完整菱形分支优化材料索引

## 提交内容

| 要查看的内容 | 从这里开始 |
| --- | --- |
| 代码补丁 | [cmov-diamond.patch](cmov-diamond.patch) 包含优化实现和两份 x86 回归测试。[改动报告](change-report.md)说明每处改动的原因、构建方法和测试命令。 |
| Docker 镜像与测试 | 下载[完整提交包](https://github.com/7774596/llvm_bolt_2026fall/releases/tag/project1-r2)，按[容器说明](container/README.md)运行。默认脚本会验证 10 组负载。 |
| 设计文档 | [从像素混合理解条件移动](design.md)，包括优化思路、实现、实验结果和局限性。 |
| 实验报告 | [不同负载上的效果](experiment-report.md)，从预测错误次数和程序用时解释热点循环与完整应用的差别。 |

### 下载和校验

Git 仓库提供源代码、脚本、报告和实验数据。预编译工具、可执行负载、原始采样文件和 Docker 镜像在完整提交包中。将 `bolt-diamond-project1-r2.tar.gz` 和 `project1-r2.sha256` 下载到同一目录，执行以下命令。

```bash
sha256sum -c project1-r2.sha256
tar -xzf bolt-diamond-project1-r2.tar.gz
cd bolt-diamond-submission
sha256sum --quiet -c SHA256SUMS
cd ccfa-workfiles/ideas/bolt-diamond-cmov
```

下表中的路径从最后进入的目录算起。两版工具应用了同一份补丁，默认使用 LLVM 主线版。

| 版本 | 包内的 `llvm-bolt` | 包内的 Docker 镜像 |
| --- | --- | --- |
| [LLVM 主线 `8967b2c`](build/main-8967b2c/llvm-bolt.version) | `build/main-8967b2c/obj/bin/llvm-bolt` | `build/main-8967b2c/delivery/bolt-diamond-amd64.tar` |
| LLVM `llvmorg-23.1.6` | `build/llvm-x86/bin/llvm-bolt` | `build/delivery/bolt-diamond-amd64.tar` |

## 从实验结论找到原始数据

五份 CSV 共记录 960 次计时，每行对应一次进程运行。JSON 给出各组中位数、配对变化和 95% 置信区间。重新计时请看[实验报告的复现步骤](experiment-report.md#6-复现实验)。

| 负载与对照 | 进程运行次数 | 原始数据 | 统计结果 |
| --- | ---: | --- | --- |
| 主线像素混合，比较开关两种设置 | 192 | [CSV](build/main-8967b2c/blend/measurements.csv) | [JSON](build/main-8967b2c/blend/summary.json) |
| LLVM 23.1.6 像素混合，比较关闭、初版和提交版 | 288 | [CSV](build/blend-final/measurements.csv) | [JSON](build/blend-final/summary.json) |
| 主线 libpng，完整读写两张图片 | 96 | [CSV](build/main-8967b2c/paeth/measurements.csv) | [JSON](build/main-8967b2c/paeth/summary.json) |
| LLVM 23.1.6 libpng，同一组图片和采样文件 | 96 | [CSV](build/paeth-tag/measurements.csv) | [JSON](build/paeth-tag/summary.json) |
| 64 位标量选择与列投影，比较乱序和连续段 | 288 | [CSV](build/experiment/measurements.csv) | [JSON](build/experiment/summary.json) |

### 负载和采样

| 要核对的问题 | 对应材料 |
| --- | --- |
| 像素顺序怎样影响改写 | [像素混合函数](benchmark/blend.c) · [输入生成和逐像素校验](benchmark/blend_driver.c) · [采样与计时](benchmark/run_blend.py) · [训练数据](build/blend-round2/) |
| BOLT 实际生成了哪些指令 | 主线的[改写前](build/main-8967b2c/blend/Og-shuffled.off.asm)和[改写后](build/main-8967b2c/blend/Og-shuffled.v2.asm)反汇编 · [GCC `-O2` 输出](build/main-8967b2c/blend/O2-shuffled.off.asm) · [三组对照](build/blend-final/) |
| PNG 测试用了哪些图片和库 | [libpng 版本](build/experiment-libpng-source/tag.txt) · [图片来源](build/experiment-libpng-source/photos/SOURCES.txt) · [构建与采样](benchmark/prepare_png.sh) · [读写与计时](benchmark/png_paeth.py) · [`-Og` 改写](build/experiment-libpng-source/Og/) · [`-O2` 跳过](build/experiment-libpng-source/O2/) |
| 64 位实验怎样控制分支形状 | [汇编函数](benchmark/select.S) · [测试驱动](benchmark/driver.c) · [采样与计时](benchmark/run.py) · [初版补丁](build/revision1/cmov-diamond.patch) · [初版和提交版生成的文件对照](build/compat-v2/checks.csv) |

提交包中的 `.perf.data` 保存 `perf` 采集的原始分支记录，`.fdata` 是 `perf2bolt` 汇总后供 BOLT 使用的数据。使用已有采样时，需要配套的输入可执行文件。初版工具位于 `build/revision1/bin/llvm-bolt`，libpng 源码包位于 `build/experiment-libpng-source/libpng.tar.gz`。

## 实现与正确性

| 检查内容 | 代码和结果 |
| --- | --- |
| 主线原有的三角形转换与本项目的区别 | [源码对照](build/upstream-check/review.md) · [上游源码](build/upstream-check/sources/) · [补丁适用性](build/upstream-check/apply-check.txt) |
| 新增选项、分支识别和选值顺序 | [CMOVConversion.cpp](../../../bolt/lib/Passes/CMOVConversion.cpp) · [头文件](../../../bolt/include/bolt/Passes/CMOVConversion.h) · [x86 指令构造器](../../../bolt/lib/Target/X86/X86MCPlusBuilder.cpp) |
| 哪些分支可以转换，哪些应当跳过 | [完整菱形测试](../../../bolt/test/X86/cmov-conversion-diamond.s) · [三角形测试](../../../bolt/test/X86/cmov-conversion.s) · [主线各负载的转换数与文件哈希](build/main-8967b2c/evidence/summary.json) |
| 16 种条件码、寄存器高位及标志位 | [独立校验程序](benchmark/verify_conditions.py) · [主线结果](build/main-8967b2c/evidence/conditions/summary.json) · [23.1.6 结果](build/conditions-v2/summary.json) |
| 调试器能否找到调用者 | [栈展开测试](../../../bolt/test/X86/cmov-conversion-diamond-cfi.s) · [GDB 脚本](build/conditions-v2/async-unwind/replay.py) · [初版输出](build/conditions-v2/async-unwind/v1.gdb.log) · [提交版输出](build/conditions-v2/async-unwind/v2.gdb.log) |
| 符号解码与图片读写结果是否一致 | [`llvm-cxxfilt` 脚本](benchmark/cxxfilt.py) · [符号语料](build/experiment-cxxfilt/corpus.json) · [解码结果](build/experiment-cxxfilt/summary.json) · [发行版 libpng 脚本](benchmark/pngtest.sh) · [PNG 文件哈希](build/experiment-pngtest/hashes.txt) |

## 构建和运行测试

| 任务 | 脚本与输出 |
| --- | --- |
| 从主线构建 BOLT | [源码提交](build/main-8967b2c/source-commit.txt) · [构建脚本](build/main-8967b2c/build-main.sh) · [补丁应用](build/main-8967b2c/patched-source.log) · [构建日志](build/main-8967b2c/build.log) · [工具哈希](build/main-8967b2c/tool-sha256.txt) |
| 运行主线回归测试 | [工具链说明](build/main-8967b2c/toolchain-and-tests.txt) · [x86 测试脚本](build/main-8967b2c/test-main-x86.sh) · [lit 输出](build/main-8967b2c/final-x86-lit.log) · [负载回放脚本](build/main-8967b2c/replay.py) |
| 对照 LLVM 23.1.6 | [编译配置](build/llvm-x86/configure.log) · [测试工具链](build/clang20-lit/toolchain.txt) · [lit 输出](build/clang20-lit/final-x86.log) · [两个版本的补丁与 CMOV 测试](build/delivery/project1-check-2026-12-10/patch.log) |
| 构建镜像，核对 10 组测试 | [镜像构建脚本](container/build.sh) · [容器入口脚本](container/replay.sh) · [主线 Docker 输出](build/delivery/project1-check-2026-12-10/docker.log) · [主线隔离回放](build/main-8967b2c/delivery/replay.log) · [23.1.6 隔离回放](build/delivery/replay.log) |
