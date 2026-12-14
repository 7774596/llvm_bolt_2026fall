# LLVM BOLT 完整菱形分支 CMOV 优化（llvm_bolt_2026fall）

LLVM BOLT Full-Diamond CMOV Conversion

本课程项目扩展 BOLT 的 x86 CMOV 转换，在执行 profile 显示分支较难预测且满足安全条件时，将完整菱形分支改写为条件移动。

## 分支

- `master` 保留原始 `llvm-project` 基线 `llvmorg-23.1.6`（`5b10d2d74929eae78912771222c9855af97496f4`）。
- `feat/bolt-diamond-cmov` 是默认分支，包含完整代码改动、测试、文档与轻量实验证据。

## 项目材料

- **[项目材料总索引](ccfa-workfiles/ideas/bolt-diamond-cmov/materials-index.md)**
- **[独立实验报告](ccfa-workfiles/ideas/bolt-diamond-cmov/experiment-report.md)**
- [设计文档](ccfa-workfiles/ideas/bolt-diamond-cmov/design.md)
- [完整改动报告](ccfa-workfiles/ideas/bolt-diamond-cmov/change-report.md)
- [最终代码补丁](ccfa-workfiles/ideas/bolt-diamond-cmov/cmov-diamond.patch)

[下载项目一完整提交包](https://github.com/7774596/llvm_bolt_2026fall/releases/tag/project1-final)（约 153 MiB）。包内含代码补丁、设计文档、两版预编译 `llvm-bolt`、Docker 镜像、一键测试脚本和原始实验数据。

将 `bolt-diamond-project1-final.tar.gz` 和 `project1-final.sha256` 下载到同一目录。在可用 Docker 的 x86-64 Linux 主机上执行以下命令，全部通过时会看到 10 行 `PASS`。

```bash
sha256sum -c project1-final.sha256
tar -xzf bolt-diamond-project1-final.tar.gz
cd bolt-diamond-submission/ccfa-workfiles/ideas/bolt-diamond-cmov
docker load -i build/main-8967b2c/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:main-8967b2c
```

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
