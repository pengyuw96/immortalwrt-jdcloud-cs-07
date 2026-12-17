# 京东云 RE-CS-07 · ImmortalWrt 有线 NSS

[下载 12 月 12 日固件和 SHA256SUMS](https://github.com/pengyuw96/immortalwrt-jdcloud-cs-07/releases/tag/snapshot-cs07-20261212) · [固件软件包清单](cs07/release/packages.manifest) · [NSS 源码](package/qca-nss/) · [内核补丁](target/linux/qualcommax/patches-6.18/) · [历史软件包](packages/)

本项目为京东云 RE-CS-07 的 **12 MiB HLOS** 布局构建有线网关固件。由 **GLM-5.4 通过 zcode** 在 Debian 上完成 Linux 6.18.67 适配、NSS 补丁整理与固件构建，pengyuw96 提供设备需求并在实机上验证升级。

| 版本 | 内容 |
| --- | --- |
| 2026-12-12 Release | ImmortalWrt SNAPSHOT `r42672+2020-f9b0ce7650`，Linux 6.18.67，`qualcommax/ipq60xx`，SquashFS |
| 2026-12-16 main | 同一内核和有线 NSS 适配，已同步 15 个软件源，保留 EasyTier、UU 等本地修改。此次只更新源码，尚未编译新镜像 |

> [!WARNING]
> 仅适用于已采用 12 MiB HLOS 分区和兼容 U-Boot 的设备。请先备份配置，核对校验值，在本地有线网络使用 sysupgrade。6 MiB 布局不能强刷，镜像不会重新分区。
>
> 12 月 12 日固件只带 Vantage 的 Tailscale 面板，缺少 `tailscale` 和 `tailscaled`。依赖这条隧道管理设备或访问子网时，请暂缓升级。

## 有线 NSS 如何工作

这份构建面向使用独立 AP 的有线网关。Linux 负责防火墙、路由与连接跟踪。ECM 根据连接状态、接口和规则判断流量能否卸载，符合条件的连接由 NSS 接手后续转发。代理在本机终止的连接、复杂策略及部分队列配置仍可能走 CPU。

| 组件 | 在本机的职责 |
| --- | --- |
| [SSDK](package/qca-nss/qca-ssdk/) 与 [NSS DP](package/qca-nss/qca-nss-dp/) | 管理交换端口，提供以太网数据通路 |
| [NSS 固件](package/qca-nss/nss-firmware/) 与 [核心驱动](package/qca-nss/qca-nss-drv/) | 加载 NSS 微码，在 Linux 和加速核心之间传递控制消息和数据 |
| [ECM](package/qca-nss/qca-nss-ecm/) | 跟踪连接，建立、更新和撤销卸载规则 |
| [NSS Clients](package/qca-nss/qca-nss-clients/) | 支持 PPPoE、VLAN、网桥、LAG、GRE、镜像和 Qdisc 等接口与功能 |

固件包含 `sqm-scripts-nss`。NSS、ECM 和队列模块已打包，实机已确认 ECM 加载。各类流量的实际卸载率、开启 SQM 后的吞吐量和延迟尚未做对照测试。

### 从 NSS 源码树移植到 6.18.67

构建从 [VIKINGYFY 的 NSS 分支基线](https://github.com/VIKINGYFY/immortalwrt/commit/f9b0ce7650fdcc7f4793256a3ae43c1132e2bc49) 合入 [ImmortalWrt 官方源码](https://github.com/immortalwrt/immortalwrt/commit/fd1d588c866204832bd7dbefd1c22add17128454)。原构建记录中的内核适配提交为 `94aee25bb8`，可在[本地提交补丁集](cs07/patches/local-series.mbox)中查看逐行差异。

1. **更新内核基线。** 从 6.18.66 升至 [6.18.67](target/linux/generic/kernel-6.18)，更新源码哈希。清理稳定版或通用补丁队列已覆盖的 0092、0186、0188、0808 等补丁，避免重复应用。
2. **对齐 ECM 接口。** [核心补丁](target/linux/qualcommax/patches-6.18/0600-1-qca-nss-ecm-support-CORE.patch)适配 `__gre_xmit` 的 flags 参数，[链路聚合补丁](target/linux/qualcommax/patches-6.18/0600-4-qca-nss-ecm-support-net-bonding-over-LAG-interface.patch)对齐 bonding 返回值和通知工作队列上下文。保留原有 ECM 处理逻辑。
3. **解除有线模块对无线符号的依赖。** 关闭 Wi-Fi Offload 后，GRE 和 Mirror 仍引用无线虚拟接口函数，导致模块链接检查失败。[Makefile](package/qca-nss/qca-nss-clients/Makefile) 根据驱动构建条件设置 `NSS_CLIENTS_NO_WIFI_OFFLOAD`，[014 补丁](package/qca-nss/qca-nss-clients/patches/014-compat-gre-mirror-build-without-wifi-offload.patch)据此排除无线分支。保留有线 GRE 和 Mirror，镜像未打包 ath11k 和 Wi-Fi Mesh Manager。
4. **适配闪存布局。** 增加 `jdcloud_re-cs-07-12m` 设备配置和[只读分区检查](package/base/cs07-12m-layout/)。发布镜像的内核 FIT 为 7,671,060 字节，兼容版本为 2.0。

## 安全修复与边界

| 位置 | 12 月 12 日固件包含的改动 |
| --- | --- |
| [IPv6 GRO](https://git.kernel.org/linus/050f2adb60434a2b4dee2cf3350269379a32cf72) | 限制接收聚合时解析的扩展头数量，修复偏移截断引起的越界读取风险 |
| [IPv6 SYN Cookie](https://git.kernel.org/linus/7411fb1929075884648e9db0b9ec7e424c095185) | 初始化请求套接字地址字段，避免未初始化内存被读取和地址类型误判 |
| SSH 与网络服务 | 更新 Dropbear 2026.95、OpenSSL 3.5.10、Nginx 1.30.9、curl 8.24.0、Samba 4.24.10、Transmission 4.1.5 |
| 构建机保护 | [EasyTier](cs07/patches/easytier.diff) 和 [UU](cs07/patches/uugame.diff) 在组装根文件系统时跳过针对宿主机的安装后操作，避免修改构建机的配置或权限 |

前两项随 [Linux 6.18.67](https://www.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.18.67) 合入。12 月 16 日未升级内核，未将 [6.18.68](https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.18.68) 新增的连接跟踪修复列入本版。第三方内核模块须与本版内核 ABI 匹配。

## 发布固件内置软件

以下按 [512 条软件包记录](cs07/release/packages.manifest)整理，包含 33 个 LuCI 应用。安装情况以清单为准，服务是否启用取决于配置。

| 用途 | 主要软件 |
| --- | --- |
| DNS 与分流 | AdGuard Home、MosDNS 5.3.4、SmartDNS 48.5、Clashoo、PassWall、PBR、设备独立网关 |
| 网络与互联 | EasyTier 2.7.0、ZeroTier 1.16.2、WireGuard、DDNS-Go、UPnP、FullCone NAT |
| 加速与监控 | 有线 NSS、SQM、UU 游戏加速器、Bandix、LuCI Statistics、Watchcat、Watchdog |
| 管理与存储 | Vantage、ttyd、DiskMan、QuickFile、Samba 4、qBittorrent、微信推送、网络唤醒 |

## 从 main 构建

12 月 16 日在独立副本上重建索引并运行两次 `make defconfig`。原有内置软件包选择、内核和 NSS 选项保持一致。首次扫描出现依赖警告，包括 UU 声明的 `libstdcpp6`。旧镜像清单包含该库，更新后的完整构建仍待验证。

### qBittorrent 5.3 WebUI

当前源码默认编入标准 qBittorrent 与 LuCI，服务默认关闭。启用后通过 LAN IPv4 和 LuCI 配置的端口访问，默认 18080。保留配置升级时，旧的 8080 自动迁移到 18080，其他自定义端口保持不变。每次启动按新版 [WebUI] 写入端口，并传递 --webui-port。启用 CSRF 和中文界面，关闭自动添加公共 Tracker。

全新配置或沿用旧出厂密码时，首次启用生成随机密码。用户名为 admin。通过 SSH 执行 `cat /etc/qBittorrent/initial-password`，妥善保存后删除该文件。已经自定义的密码保留。旧版已发布镜像不会随源码变更自动更新。

在支持符号链接的 Linux 文件系统上克隆仓库，安装 ImmortalWrt 构建依赖后执行以下命令。首次构建仍需联网下载内核和软件包的上游源文件。

```sh
git clone https://github.com/pengyuw96/immortalwrt-jdcloud-cs-07.git
cd immortalwrt-jdcloud-cs-07
cp cs07/build.config .config
./scripts/feeds update -i $(awk '$1 == "src-git" && $2 != "devgateway" {print $2}' feeds.conf)
make defconfig
make download -j4
make -j4 V=s
```

- 仓库已包含 [feeds 源码](feeds/)、[对应提交](cs07/feeds.lock)和 [1,995 个软件包链接](package/feeds/)。首次构建只重建索引，保留已选来源。独立 devgateway 源的根目录 Makefile 无法被索引器正确识别，同名应用已由 kenzok 提供。
- [固件构建记录](cs07/release/)保留发布时的配置、软件源版本和校验值。当前源码含本地修改，[补丁目录](cs07/patches/)供审阅，请勿重复应用。编译机的签名私钥、运行数据和缓存均未上传。
- [历史软件包](packages/)按原日期保留。源码遵循[项目许可](COPYING)及各上游软件包的许可条款。
