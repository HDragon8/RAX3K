#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
sed -i 's/192.168.1.1/192.168.10.1/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
sed -i 's/ImmortalWrt/noodlesWrt/g' package/base-files/files/bin/config_generate

# Modify filename, add date prefix
# sed -i 's|IMG_PREFIX:=|IMG_PREFIX:=AP-$(shell TZ="Asia/Shanghai" date +"%Y%m%d")-|' include/image.mk
sed -i "s|\$(VERSION_DIST_SANITIZED)-|\$(VERSION_DIST_SANITIZED)-$(TZ=Asia/Shanghai date +%Y%m%d)-|" include/image.mk

sed -i '/sed -i "\/log-facility\/d" "\/etc\/dnsmasq.conf"/i sed -i '\''/BUILD_ID/d'\'' /etc/os-release\necho "BUILD_ID='\''R261212'\''" >> /etc/os-release' package/emortal/default-settings/files/99-default-settings

# maofan默认主题
#sed -i '2a\#maofan theme\nuci set luci.main.mediaurlbase='\''/luci-static/maofan'\''\nuci set luci.main.lang=auto\nuci commit luci\n' package/emortal/default-settings/files/99-default-settings

### 本地 LLVM 构建
#sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile

### 添加固件编译信息
JS_SRC="noodles/10_system.js"
JS_DST="feeds/luci/modules/luci-mod-status/htdocs/luci-static/resources/view/status/include/10_system.js"

cp -f "$JS_SRC" "$JS_DST"
chmod 644 "$JS_DST"
echo "10_system.js 替换完成"

# 替换 OpenWrt banner
BANNER_SRC="noodles/banner"
BANNER_DST="package/base-files/files/etc/banner"

cp -f "$BANNER_SRC" "$BANNER_DST"
chmod 644 "$BANNER_DST"
echo "banner 替换完成"

