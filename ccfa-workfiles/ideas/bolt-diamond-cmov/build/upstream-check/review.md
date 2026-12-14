# 主线 BOLT 为什么会漏掉完整菱形

项目以 [LLVM 主线提交 `8967b2c`](https://github.com/llvm/llvm-project/commit/8967b2cf0f306f1cbcc6fe22223fd40447972fc3) 为对照。在这个版本中，BOLT 已经能生成条件移动指令，但它只从一条分支路径中提取赋值。两条路径都要赋值时，原有的控制流匹配就会失败。

## 从一条路径到两条路径

下面两段代码只差一个 `else`，它却改变了 BOLT 判断能否转换的依据。

```c
// 三角形
if (cond)
    dst = a;

// 完整菱形
if (cond)
    dst = a;
else
    dst = b;
```

原有的 [`isIfThenSubgraph`](sources/bolt/lib/Passes/CMOVConversion.cpp#L64-L91) 要求两个分支目标之间有一条直接的边。

第一段代码满足这个要求。条件为假时，程序直接到汇合块。条件为真时，程序先执行 `dst = a`，再进入同一个汇合块。赋值块到汇合块的这条边，正是 BOLT [把赋值改成条件移动](sources/bolt/lib/Passes/CMOVConversion.cpp#L246-L257)时要找的结构。

加上 `else` 后，条件跳转的两个目标变成了两个并列的赋值块。它们各自通向第三个块，彼此之间没有直接的边，因此交换检查顺序也匹配不到。

[本项目的补丁](../../cmov-diamond.patch)同时检查两条路径，找到共同的目标寄存器和汇合点，再根据采样决定是否改写。生成指令时复用已有的 [x86 指令构造器](sources/bolt/lib/Target/X86/X86MCPlusBuilder.cpp#L1752-L1817)。源和目标寄存器重合时，赋值顺序还会影响结果，具体处理见[改动报告](../../change-report.md)。

## 如何核对上游实现

[优化流程](sources/bolt/lib/Rewrite/BinaryPassManager.cpp#L477-L478)注册了 `cmov-conversion`。在 [`LLVMBOLTPasses` 的 51 个 C++ 源文件](sources/bolt/lib/Passes/CMakeLists.txt)中，按 `CMOV`、`conditional move`、`if-conversion`、`diamond` 和 `hammock` 等关键词[检索](matches.txt)，还能找到 [`TailDuplication`](sources/bolt/lib/Passes/TailDuplication.cpp#L163-L180)。它在复制传播时检查已有的条件移动指令。在这批源码中，没有找到其他能将完整菱形改成条件移动的优化。

[主线提交号](refs-main.txt)与[上游提交文件](commit.patch)对应。主线和开发基线 `llvmorg-23.1.6` 的原始 `CMOVConversion.cpp` 逐字节相同。[补丁检查](apply-check.txt)和[两版源码的应用结果](../delivery/project1-check-2026-12-10/patch.log)可用于核对版本。

从本文档所在的 `build/upstream-check/` 目录运行以下命令，即可离线校验上游源码，并在临时目录检查补丁是否适用。

```bash
sha256sum --quiet -c SHA256SUMS
patch_file=$(realpath ../../cmov-diamond.patch)
work=$(mktemp -d)
cp -R sources/bolt "$work/"
git -C "$work" apply --check "$patch_file"
```

如需从 LLVM 重新获取同一提交的源码，[`snapshot.py`](snapshot.py)按完整提交号下载文件并生成校验清单和检索结果。[`check_patch.py`](check_patch.py)还会访问上游确认新增测试文件的路径，并写入补丁检查结果。
