# 高质量<免费>交流群

[IPQ技术讨论群](https://qm.qq.com/q/v7nMhzB4oU)

# 高质量<付费>中转站

[LiBwrt-Ai](https://api.zipimg.cn/register?aff=LR7FSZ2ZZ4D3)

# 本地编译器

https://github.com/VIKINGYFY/OWRT-Tools.git

# 自用修改版插件

https://github.com/VIKINGYFY/packages.git

# OpenWRT-CI

官方版：

https://github.com/immortalwrt/immortalwrt.git

自用版：

https://github.com/VIKINGYFY/immortalwrt.git

# U-BOOT

高通版-沉心：

https://github.com/chenxin527/uboot-qsdk12.5-build.git

高通版-小猪：

https://github.com/1980490718/u-boot-2016.git

联发科-全新版：

https://github.com/VIKINGYFY/UBOOT-CI/releases

联发科-官方版：

https://drive.wrt.moe/uboot/mediatek

# 固件简要说明

固件每天早上5点自动编译。

固件信息里的时间为编译开始的时间，方便核对上游源码提交时间。

MEDIATEK系列、QUALCOMMAX系列、ROCKCHIP系列、X86系列。

## AutoBuild-Packages 插件

构建时会导入 AutoBuild-Packages 中的额外插件，已有同名软件包优先。可以在 Actions 的 `PACKAGE` 参数里按需启用，例如 `CONFIG_PACKAGE_luci-app-iperf3-server=y\nCONFIG_PACKAGE_luci-app-shutdown=y`。软件包能否启用取决于所选平台和上游依赖。

## X86 在线更新

默认分支使用 `VIKINGYFY/immortalwrt:owrt` 构建 X86 标准配置时，会内置 AutoBuild-Packages 的固件更新插件。在线更新适用于 UEFI 启动的 x86-64 SquashFS 固件。首次安装使用 Release 中形如 `AutoBuild-immortalwrt-x86_64-R25.12-20251222-Full-9b5e2.img.gz` 的镜像，末尾 5 位为镜像 SHA-256 的前缀。该镜像和 API 都发布到固定的 AutoUpdate Release。安装后可在 LuCI 的固件更新页面查看和安装新版本。路由器优先从本仓库的 `releases/download/AutoUpdate/API` 获取升级信息。标准 X86 固件发布后会刷新该附件，附件下载失败时回退到 GitHub 的 AutoUpdate 标签 API。

# 目录简要说明

workflows——自定义CI配置

Scripts——自定义脚本

Config——自定义配置

#
[![Stargazers over time](https://starchart.cc/VIKINGYFY/OpenWRT-CI.svg?variant=adaptive)](https://starchart.cc/VIKINGYFY/OpenWRT-CI)
