#!/bin/sh
# 从厂商服务器下载对应架构的驱动发布 zip，解包其中的 deb 到目标目录。
#
# 用法: get-upstream.sh <amd64|arm64> <目标目录>
#
# 上游发布包为带日期的固定 URL，无法用 debian/watch + uscan 自动探测版本，
# 因此由本脚本在构建时按架构下载。升级上游版本时修改下方 URL 即可。
set -eu

ARCH="$1"
DEST="$2"

case "$ARCH" in
    amd64)
        URL="https://www.jemoic.com/static/upload/other/20261130/1796030281985558.zip"
        ;;
    arm64)
        URL="https://www.jemoic.com/static/upload/other/20261130/1796030300669518.zip"
        ;;
    *)
        echo "E: 不支持的架构: $ARCH" >&2
        exit 1
        ;;
esac

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT HUP INT TERM

# 厂商站点证书链不完整，使用 --no-check-certificate 下载。
wget -q -O "$WORK/pkg.zip" "$URL"

unzip -oq "$WORK/pkg.zip" -d "$WORK/unzipped"
DEB="$(find "$WORK/unzipped" -maxdepth 1 -type f -name '*.deb' | head -n 1)"
if [ -z "$DEB" ]; then
    echo "E: 下载的 zip 中未找到 .deb 文件" >&2
    exit 1
fi

mkdir -p "$DEST"
dpkg-deb -x "$DEB" "$DEST"
