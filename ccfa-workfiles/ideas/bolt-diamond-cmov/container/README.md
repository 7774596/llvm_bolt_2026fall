# Diamond CMOV 实验镜像

冻结版本归档位于 `build/delivery/bolt-diamond-amd64.tar`，主线快照归档位于 `build/main-8967b2c/delivery/bolt-diamond-amd64.tar`。在有 Docker 的 x86-64 Linux 主机加载后，默认命令会使用已采集的 LBR profile 重写二进制并运行正确性测试。回放仅需 CPU。

在项目的 `ccfa-workfiles/ideas/bolt-diamond-cmov` 目录可以直接加载并运行镜像。

```bash
(cd build/delivery && sha256sum -c SHA256SUMS)
docker load --input build/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:23.1.6-v2
docker run --rm bolt-diamond:23.1.6-v2 llvm-bolt --version
(cd build/main-8967b2c/delivery && sha256sum -c SHA256SUMS)
docker load -i build/main-8967b2c/delivery/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:main-8967b2c
```

默认回放覆盖五个负载、十组配置。标量选择、向量投影和 32 位像素混合均使用开关关闭和开启的 BOLT 重写同一输入，再运行两种测试分布和两个种子，检查原始程序及两份重写结果。`llvm-cxxfilt` 使用 20,000 个留出的 LLVM 符号，逐字节比较原始程序与两份重写结果的标准输出。libpng 1.6.37 载入与宿主机实验相同的照片训练 profile，使用另两张 LLVM 文档插图测试 PNG 往返。它的 `-Og` 构建命中 `png_setup_paeth_row`，`-O2` 构建跳过，两组都逐字节比较输出图像。命中的目标检查 pass 计数及反汇编中的 CMOV，跳过的目标逐字节比较完整 ELF。容器内的 `/opt/bolt/SHA256SUMS` 记录工具、输入 ELF、profile 和源文件的哈希。回放输出用于验证功能和选择条件，性能数据见宿主机上的配对实验。

镜像包含 `llvm-bolt`、`llvm-objdump`、测试程序及源代码、实测 fdata、BusyBox、运行时动态库和许可证。两个标签各自包含对应 LLVM 版本编译的 BOLT 与 llvm-objdump。构建脚本会将 BusyBox 与运行时库的 Ubuntu 包名、版本写入镜像内 `/opt/bolt/packages.tsv`，许可证放在 `/usr/share/doc` 和 `/usr/share/common-licenses`。

## 2026-12-10 主线镜像验收

从课程提交包提取主线镜像，使用 Docker 28.2.2 实际加载并运行镜像自带的默认命令。回放打印十行 `PASS`，最后一行为 `PASS  pngtest -O2 on two LLVM documentation images`，退出码为 0。上面的简短命令供有可用 Docker daemon 的 x86-64 Linux 主机使用。

本机账号无法连接共享 Docker socket，验收使用临时私有 daemon 与系统 runc。用户命名空间只映射单个 GID，且无法读取宿主 AppArmor 配置，因此这次容器运行额外挂载私有命名空间的 `/dev/pts`，并仅对该容器指定 `--security-opt=apparmor=unconfined`。上述两个参数属于本次私有环境的运行条件。另从镜像归档独立读取配置，在隔离的 OCI 根文件系统中执行其默认命令，也通过十组测试。[Docker 实跑记录](../build/delivery/project1-check-2026-12-10/docker.log) · [独立回放输出](../build/delivery/project1-check-2026-12-10/oci-replay.log)

## 从宿主机构建归档

构建脚本使用 Ubuntu 22.04 x86-64、静态 BusyBox、GNU tar、Python 3、umoci、skopeo 和 bubblewrap。需要已有 BOLT 可执行文件、对应负载的输入 ELF、实测 profile 和符号语料，以及宿主机用户命名空间支持。在已有实验结果的项目目录可以直接重建归档。

```bash
bash container/build.sh build/delivery-rebuilt
```

可通过 `BOLT_BIN`、`SELECT_PROFILES`、`BLEND_PROFILES`、`CXXFILT_PROFILES`、`PNG_PROFILES` 指定工具和实验目录。默认分别为 `build/llvm-x86/bin`、`build/experiment`、`build/blend-round2`、`build/experiment-cxxfilt`、`build/experiment-libpng-source`。输出路径应为新目录。构建器将 rootfs 写为 OCI 镜像，导出为 Docker archive 后回读归档，在独立用户、网络及进程命名空间中运行默认回放，保存镜像配置、清单、归档哈希和运行日志。构建过程无需连接注册表或 Docker daemon。

## 针对主线快照独立打包

同一个构建器支持单独指定工具目录和镜像标签。下例使用 GitHub `main` 的快照 `8967b2cf0f306f1cbcc6fe22223fd40447972fc3`。先将 `main_bin` 设为该快照应用本补丁后编出的工具目录，其中需要有 `llvm-bolt` 和 `llvm-objdump`。

```bash
main_bin=/path/to/patched-main-build/bin
BOLT_BIN="$main_bin" BOLT_IMAGE_TAG=main-8967b2c \
  bash container/build.sh build/main-8967b2c/delivery-rebuilt
docker load -i build/main-8967b2c/delivery-rebuilt/bolt-diamond-amd64.tar
docker run --rm --network none bolt-diamond:main-8967b2c
```

两种镜像使用相同的输入 ELF 和实采 profile。默认标签 `23.1.6-v2` 对应冻结版本，环境变量 `BOLT_IMAGE_TAG` 更改本次导出的 `bolt-diamond` 镜像标签。
