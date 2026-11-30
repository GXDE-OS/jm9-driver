# jm9-driver

景嘉微 JM9200（MWV207）显卡驱动，仓库中按架构保存了预构建好的文件：

- `amd64/`：x86_64 平台的驱动文件
- `arm64/`：aarch64 平台的驱动文件

每个架构目录下的 `DEBIAN/` 仅为参考（原打包方式的元数据）。现在使用标准的
Debian 源码包结构，`dpkg-buildpackage` 会根据 `debian/` 中的配置自动生成
`DEBIAN/control`、`DEBIAN/md5sums` 以及 maintainer scripts，无需再手工维护
这些文件。

## 构建依赖

```bash
sudo apt install build-essential debhelper fakeroot dpkg-dev
```

## 构建

在项目根目录执行，`<arch>` 为 `amd64` 或 `arm64`：

```bash
dpkg-buildpackage -b -us -uc -rfakeroot -a<arch>
```

例如构建 arm64 包：

```bash
dpkg-buildpackage -b -us -uc -rfakeroot -aarm64
```

省略 `-a<arch>` 时按当前主机架构构建。生成的 `mwv207-dev_<version>_<arch>.deb`
以及 `.changes`、`.buildinfo` 位于项目根目录的上一级目录；中间打包目录位于
`debian/mwv207-dev/`，可用 `fakeroot debian/rules clean` 清理。
