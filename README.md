# LLVM BOLT 完整菱形分支优化

当程序根据一个条件从两个寄存器中选值时，CPU 纠正一次预测错误的代价可能远高于赋值本身。本项目为 BOLT 增加了 `--cmov-conversion-diamond` 选项。它根据运行时采样，把难预测的跳转和两条赋值路径合并为条件移动指令。

在 LLVM 主线提交 `8967b2c` 上应用补丁后，乱序像素混合的用时缩短了 **71.34%**。在 libpng 的完整读写测试中，用时变化为 **−0.25%**，95% 置信区间包含零。[实验报告](ccfa-workfiles/ideas/bolt-diamond-cmov/experiment-report.md)解释了为什么同样消除一处跳转，收益却相差这么多。

[设计文档](ccfa-workfiles/ideas/bolt-diamond-cmov/design.md) · [代码补丁](ccfa-workfiles/ideas/bolt-diamond-cmov/cmov-diamond.patch) · [改动报告](ccfa-workfiles/ideas/bolt-diamond-cmov/change-report.md) · [材料索引](ccfa-workfiles/ideas/bolt-diamond-cmov/materials-index.md)

## 运行 10 组测试

从[项目一 Release](https://github.com/7774596/llvm_bolt_2026fall/releases/tag/project1-r2) 下载 [完整提交包](https://github.com/7774596/llvm_bolt_2026fall/releases/download/project1-r2/bolt-diamond-project1-r2.tar.gz)和[校验文件](https://github.com/7774596/llvm_bolt_2026fall/releases/download/project1-r2/project1-r2.sha256)。在装有 Docker 的 x86-64 Linux 主机上进入下载目录，执行以下命令。

```bash
sha256sum -c project1-r2.sha256
tar -xzf bolt-diamond-project1-r2.tar.gz
cd bolt-diamond-submission/ccfa-workfiles/ideas/bolt-diamond-cmov
docker load -i build/main-8967b2c/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:main-8967b2c
```

镜像自带 BOLT、负载和采样文件。脚本会重新生成开启和关闭优化的两个版本，运行程序并核对结果。输出 **10 行 `PASS`** 且退出码为 0，表示所有测试通过。[容器说明](ccfa-workfiles/ideas/bolt-diamond-cmov/container/README.md)列出了每组测试应该改写或保留的分支。

## 源码版本

`master` 保留 LLVM `llvmorg-23.1.6` 的原始源码，默认分支 `feat/bolt-diamond-cmov` 在此基础上加入优化、测试和文档。同一份补丁也在[选定的 LLVM 主线提交](ccfa-workfiles/ideas/bolt-diamond-cmov/build/upstream-check/review.md)上编译并通过测试。提交包提供两个版本的预编译工具和镜像。

---

# The LLVM Compiler Infrastructure

[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/llvm/llvm-project/badge)](https://securityscorecards.dev/viewer/?uri=github.com/llvm/llvm-project)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/8273/badge)](https://www.bestpractices.dev/projects/8273)
[![libc++](https://github.com/llvm/llvm-project/actions/workflows/libcxx-build-and-test.yaml/badge.svg?branch=main&event=schedule)](https://github.com/llvm/llvm-project/actions/workflows/libcxx-build-and-test.yaml?query=event%3Aschedule)

Welcome to the LLVM project!

This repository contains the source code for LLVM, a toolkit for the
construction of highly optimized compilers, optimizers, and run-time
environments.

The LLVM project has multiple components. The core of the project is
itself called "LLVM". This contains all of the tools, libraries, and header
files needed to process intermediate representations and convert them into
object files. Tools include an assembler, disassembler, bitcode analyzer, and
bitcode optimizer.

C-like languages use the [Clang](https://clang.llvm.org/) frontend. This
component compiles C, C++, Objective-C, and Objective-C++ code into LLVM bitcode
-- and from there into object files, using LLVM.

Other components include:
the [libc++ C++ standard library](https://libcxx.llvm.org),
the [LLD linker](https://lld.llvm.org), and more.

## Getting the Source Code and Building LLVM

Consult the
[Getting Started with LLVM](https://llvm.org/docs/GettingStarted.html#getting-the-source-code-and-building-llvm)
page for information on building and running LLVM.

For information on how to contribute to the LLVM project, please take a look at
the [Contributing to LLVM](https://llvm.org/docs/Contributing.html) guide.

## Getting in touch

Join the [LLVM Discourse forums](https://discourse.llvm.org/), [Discord
chat](https://discord.gg/xS7Z362),
[LLVM Office Hours](https://llvm.org/docs/GettingInvolved.html#office-hours) or
[Regular sync-ups](https://llvm.org/docs/GettingInvolved.html#online-sync-ups).

The LLVM project has adopted a [code of conduct](https://llvm.org/docs/CodeOfConduct.html) for
participants to all modes of communication within the project.
