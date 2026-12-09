# CS-07 软件包增减 + 内核 CVE 回移植（2026-12-10）

源码树：`/workspace/cs07-nss-security-20261125-source`
编译：packages-only，exit 0；**未**打包固件 / **未**刷机 / **未**推 GitHub
内核：仍为 **6.18.64**（NSS 线）

## 已去掉

| 包 | 说明 |
|----|------|
| tower / luci-app-tower | .config 取消；bin apk 已删；package/cleanup |
| honk / luci-app-honk | 同上 |
| lucky / luci-app-lucky / luci-i18n-lucky-zh-cn | 同上 |
| vlmcsd / luci-app-vlmcsd（KMS） | 继续不内嵌 |
| tailscale | 继续不内嵌 |

## 新增（均已编进 apk）

| 包 | 版本 | 来源 | 架构说明 |
|----|------|------|----------|
| luci-app-uugamebooster | **2.6-r1** | [xiaodoudou/luci-app-uugamebooster](https://github.com/xiaodoudou/luci-app-uugamebooster) | README 标明支持 aarch64；运行时下载官方二进制。`libstdcpp6` 已改为本树的 `libstdcpp`。SDK 编出的包无预编译 view filter（设备列表能力受限），aarch64 上加速器本体可原生运行。中文包：luci-i18n-uugamebooster-zh-cn |
| luci-app-device-gateway | **1.0.0-r1** | [huladabang/luci-app-device-gateway](https://github.com/huladabang/luci-app-device-gateway) | `LUCI_PKGARCH=all`，按设备分配 IPv4/网关/DNS；依赖本机 dnsmasq DHCP 标签（本树为 dnsmasq-full） |
| luci-app-transmission + cli/daemon/remote | LuCI 26.328… / **transmission 4.1.3-r3** | feeds/packages + feeds/luci | `luci-app-transmission` **依赖** `transmission-web-control`，故一并编入（未单独多加 transmission-web） |
| luci-i18n-transmission-zh-cn | 已编 | feeds/luci | |

未选用：lmq8267（非通用版上游）、fengqi（通用 openwrt-$(ARCH) 二进制，PC/手机加速弱于 xiaodoudou）。

## ZeroTier（确认）

| 包 | 版本 | 路径 |
|----|------|------|
| zerotier | **1.16.2-r1** | `bin/packages/.../packages/zerotier-1.16.2-r1.apk` |
| luci-app-zerotier | 26.328.10257~6839c87 | luci/ |
| luci-i18n-zerotier-zh-cn | 同上 | luci/ |

.config 仍为 =y，**未删除**。

## 上一轮保留

- dnsmasq-full **2.93-r17**
- adguardhome **1.0.2-r1**
- ddns-go **6.18.1-r1**
- luci-app-passwall **26.12.1-r1**
- wolultra、有线 NSS、无 appfilter / eMMC 健康 / 普通 WOL

## 近期内核安全漏洞（对照 6.18.64）

| 编号 | 影响 | 上游修复版本 | 本树原状 | 本次处理 |
|------|------|--------------|----------|----------|
| **CVE-2026-139281** | IPv6 分片 conntrack 偏移截断，可能绕过防火墙 | 6.18.**65**+ | 6.18.64 未含 | **已在 6.18.64 上打补丁** `990-CVE-2026-139281-...`（stable commit c6168a32… `nf_conntrack: avoid truncating IPv6 nexthdr offset`），编译时 Applying 成功 |
| **CVE-2026-143532** | 非特权用户经 SO_REUSEPORT 绑定缓存劫持 TCP 端口 | 6.18.**67**+ | 6.18.64 未含 | **已打** `993-...`（982572c0…）；并附带相关加固 `991` fastreuse 初始化（6.18.65）、`992` TCP-AO/MD5 认证绕过修复（6.18.66）。Applying 均成功 |
| 6.18.65–67 中其余大量改动 | 杂项驱动/网络修复 | 需升内核 | — | **未整包升内核**（NSS 补丁无法合入 6.18.65+） |

说明：路由器场景下 CVE-2026-143532 需本机非特权代码执行才有实际威胁；CVE-2026-139281 主要影响有全球 IPv6 WAN 的场景。补丁在 `target/linux/generic/pending-6.18/990`–`993`。

## 产物路径

`/workspace/cs07-nss-security-20261125-source/bin/packages/aarch64_cortex-a53/`
笔记：`/workspace/cs07-20261210-notes/`（build2.log exit 0）
