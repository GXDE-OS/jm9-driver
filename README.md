# jm9-driver

景嘉微 JM9XXX（MWV207）显卡驱动，支持 6.x 和 7.x 内核。

## 构建

驱动二进制不随仓库分发，构建时按架构从厂商服务器自动下载：

```bash
dpkg-buildpackage -b -us -uc              # 当前架构
dpkg-buildpackage -b -us -uc -aarm64      # 指定 arm64
```

`debian/get-upstream.sh` 中维护上游下载 URL；`patch/jm9-kernel-compat.patch` 为高版本内核（6.6 / 6.18 / 7.3 等）的 DKMS 源码兼容性补丁。

## gxdm 显示后端

本包装有 `/etc/gxdm.conf.d/99-mwv207-x11.conf`，强制 gxdm 使用 X11 后端。
原因：景嘉微 1.8.3 用户态 EGL 库在 Qt6 Wayland 后端下会崩溃
（`_BindWindow` → `wl_proxy_set_queue`），与内核驱动无关。

- 该文件是 dpkg conffile，用户可自行修改。
- 若系统 `/etc/gxdm.conf` 中显式设置了 `DisplayServer=wayland`，其优先级高于 drop-in，需手动改为 `x11` 或删除该行。
