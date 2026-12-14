# 用 Docker 验证 BOLT 的菱形分支优化

## 运行主线版

从 [GitHub Releases](https://github.com/7774596/llvm_bolt_2026fall/releases/latest) 下载并解压完整提交包。镜像内已有 `llvm-bolt`、测试程序、输入数据和实测的分支采样文件。只需一台装有 Docker 的 x86-64 Linux 主机，测试全程使用 CPU，可离线运行。

在解压得到的 `bolt-diamond-submission/` 目录执行以下命令。第一行进入项目目录，后文的命令都从这个目录运行。

```bash
cd ccfa-workfiles/ideas/bolt-diamond-cmov
(cd build/main-8967b2c/delivery && sha256sum -c SHA256SUMS)
docker load -i build/main-8967b2c/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:main-8967b2c
```

**成功时会看到 10 行 `PASS`，退出码为 0。** 最后一行为 `PASS  pngtest -O2 on two LLVM documentation images`。如果想核对工具版本，运行 `docker run --rm --network none bolt-diamond:main-8967b2c llvm-bolt --version`，输出中的 BOLT 提交号以 `8967b2c` 开头。

## 这 10 组测试检查什么

容器启动后自动运行 [`/opt/bolt/replay.sh`](replay.sh)。脚本先根据 `/opt/bolt/SHA256SUMS` 校验工具和测试文件，再用同一份程序和采样数据运行两次 BOLT。两次都开启 `--cmov-conversion`，第二次额外开启 `--cmov-conversion-diamond`。脚本会执行原程序和两个改写版本，比较三者的输出。

| 负载 | 组数 | 预期结果 |
| --- | ---: | --- |
| 标量选择、列投影 | 4 | 两个程序各测两组。用乱序输入采样时，BOLT 改写一处跳转。用连续段输入采样时，BOLT 保留原跳转。 |
| 像素混合（32 位选值） | 3 | `-Og` 下同样按输入顺序区分改写和跳过。`-O2` 下编译器已经生成 CMOV，BOLT 跳过。 |
| `llvm-cxxfilt` | 1 | BOLT 跳过改写。对 20,000 个未参与采样的符号，三份程序的解码输出逐字节相同。 |
| libpng 1.6.37 | 2 | `-Og` 下改写 `png_setup_paeth_row` 中的一处跳转，`-O2` 下跳过。用两张 LLVM 文档插图做完整读写，重编码后的文件与原程序的输出逐字节相同。 |

前七组测试还会分别用两个随机种子生成乱序和连续段输入，核对计算结果，再通过反汇编或转换计数判断 BOLT 是否按预期改写。输出中的 `converted=0` 表示预期保留原代码。对所有跳过改写的情况，脚本还会逐字节比较开关两种设置生成的完整可执行文件。

容器验证的是选值结果和转换条件。不同负载节省了多少时间、完整 PNG 读写使用了哪些测试照片，见[实验报告](../experiment-report.md)。

主线镜像在 Docker 28.2.2 和独立解包的 OCI 环境中均通过了十组测试。Docker 测试使用私有守护进程，受用户命名空间和宿主机权限限制，额外挂载了私有 `/dev/pts`，并仅为该容器设置了 `--security-opt=apparmor=unconfined`。具体运行条件见 [Docker 测试输出](../build/delivery/project1-check-2026-12-10/docker.log)和 [OCI 测试输出](../build/delivery/project1-check-2026-12-10/oci-replay.log)。

## 对照 LLVM 23.1.6

固定版镜像使用 `llvmorg-23.1.6` 编译的工具，测试程序、输入和采样数据与主线版相同。

```bash
(cd build/delivery && sha256sum -c SHA256SUMS)
docker load -i build/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:23.1.6-v2
```

## 从提交包重建镜像

[构建脚本](build.sh)使用 Ubuntu 22.04 x86-64 上的静态 BusyBox、GNU tar、Python 3、umoci、skopeo 和 bubblewrap。宿主机需支持非特权用户命名空间。脚本直接读取提交包中的工具和实验文件，构建时无需连接镜像仓库或 Docker 守护进程。

下面两条命令分别生成主线版和固定版镜像。输出目录必须尚未创建，重复构建时请换一个目录名。

```bash
BOLT_BIN=build/main-8967b2c/obj/bin BOLT_IMAGE_TAG=main-8967b2c \
  bash container/build.sh build/main-8967b2c/delivery-rebuilt

bash container/build.sh build/delivery-rebuilt
```

加载自行构建的镜像时，将上方 `docker load` 命令中的 `delivery` 改为 `delivery-rebuilt`。使用其他工具或实验数据时，可以按下表指定路径。

| 环境变量 | 默认值 | 用途 |
| --- | --- | --- |
| `BOLT_BIN` | `build/llvm-x86/bin` | 提供 `llvm-bolt` 和 `llvm-objdump` |
| `BOLT_IMAGE_TAG` | `23.1.6-v2` | 指定 `bolt-diamond` 的镜像标签 |
| `SELECT_PROFILES` | `build/experiment` | 标量选择和列投影 |
| `BLEND_PROFILES` | `build/blend-round2` | 像素混合 |
| `CXXFILT_PROFILES` | `build/experiment-cxxfilt` | 符号解码程序、采样文件和测试符号 |
| `PNG_PROFILES` | `build/experiment-libpng-source` | 两种编译配置的 PNG 程序、采样文件和许可证 |

脚本将 OCI 镜像导出为 `bolt-diamond-amd64.tar`，再读回归档，在隔离环境中运行同一套测试。输出目录同时保存镜像配置、清单、`SHA256SUMS` 和 `replay.log`。镜像内的 `/opt/bolt/packages.tsv` 列出了 BusyBox 及运行库的 Ubuntu 包名和版本，许可证位于 `/usr/share/doc` 和 `/usr/share/common-licenses`。
