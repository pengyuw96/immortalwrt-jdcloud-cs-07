# CS-07 软件包备份 · 2026-12-05

**2026-12-05**（Asia/Taipei）· **compiled by grok bot**

这是一次 **仅软件包** 备份，目录为 `packages/cs07-20261205/`。本次 **没有打包固件镜像**（无 sysupgrade / factory `.bin`），也 **没有刷入路由**。

Target：**qualcommax/ipq60xx** · 配置档 **jdcloud_re-cs-07-12m** · 有线 NSS/ECM，**不含 Wi-Fi**。

## 构建身份

| 项目 | 值 |
|------|-----|
| 来源 | [VIKINGYFY/immortalwrt](https://github.com/VIKINGYFY/immortalwrt) `main` [`f9b0ce7`](https://github.com/VIKINGYFY/immortalwrt/commit/f9b0ce7650fdcc7f4793256a3ae43c1132e2bc49)（仍为 NSS 分支头；`owrt` 为 PPE，未使用） |
| 版本 | SNAPSHOT `r0-f9b0ce7` |
| 内核 | Linux **6.18.64** |
| Feeds | packages [`7a34fbb`](https://github.com/immortalwrt/packages/commit/7a34fbb3596b47fd6d6438263f2d3d578c8f5c7c) · luci [`6839c87`](https://github.com/immortalwrt/luci/commit/6839c87b4da0e8274ab6c0948e688c26447c1547) |
| 架构 | `aarch64_cortex-a53` |
| LuCI | `26.328.10257~6839c87 (2026-12-05) compiled by grok bot` |

更完整的锁定信息见同目录 `source-lock.txt`。

## 相对 2026-11-28 镜像的配置变化

| 变更 | 软件包 | 说明 |
|------|--------|------|
| 移除 应用过滤 | luci-app-appfilter、appfilter、kmod-oaf、luci-i18n-appfilter-zh-cn | 未选中；编译目录里残留的 `.apk` 已从本备份排除 |
| 移除 eMMC 健康检测 | luci-app-emmc-health | 未选中；残留 `.apk` 已排除。`mmc-utils` 仍保留（仅 CLI） |
| 移除普通 WOL | luci-app-wol、luci-i18n-wol-zh-cn | 未选中；残留 `.apk` 已排除 |
| 保留 超级网络唤醒 | luci-app-wolultra、luci-i18n-wolultra-zh-cn | 仍为选中 |
| 新增 ZeroTier | zerotier **1.16.2-r1**、luci-app-zerotier、luci-i18n-zerotier-zh-cn | 本次新编入 |

## 主要软件包版本

| 软件包 | 版本 |
|---------|---------|
| clashoo / luci-app-clashoo | 2026.11.29.1.19.34-r2 / 1.32.1-r1（由 2026.11.12…-r5 / 1.32.0-r3 更新；本地 Go 安全补丁仍按 PKG_RELEASE+1 保留） |
| mosdns / luci-app-mosdns | 5.3.4-r16 / 1.7.15-r1 |
| luci-app-passwall / xray-core | 26.11.23-r1 / 26.11.9-r1 |
| nginx-ssl | 1.30.8-r1 |
| libopenssl3 / openssl-util | 3.5.9-r2（保留 12 项安全回移植） |
| smartdns / smartdns-ui | 48.5-r1 |
| adguardhome | 1.0.0-r2 |
| tailscale | 1.104.7-r3 |
| phantun | 0.8.1-r1 |
| tower / luci-app-tower | 1.1.7-r1 / 2026.11.05-r5 |
| honk / luci-app-honk | 2026.11.26-r2 / 2026.11.26-r1（默认仍不随开机启用） |
| ddns-go | 6.18.0-r1 |
| ttyd | 1.7.7-r1 |
| haproxy | 3.4.9-r1 |
| luci-theme-argon | 3.1.4-r20261113 |
| zerotier / luci-app-zerotier | **1.16.2-r1** / **26.328.10257~6839c87**（含 zh-cn） |
| luci-app-wolultra | 20261016-r1（含 zh-cn） |
| curl | 8.23.0-r2 |

其余已选插件（arpbind / autoreboot / diskman / pbr / samba4 / sqm+nss / statistics / upnp / wechatpush / easytier / watchdog / bandix / lucky / quickfile 等）与 2026-11-28 集合相同。完整列表见 `FEATURED-PACKAGES.md`。

内核仍为 **6.18.64**（NSS 补丁与升到 6.18.65 仍有冲突，本次未跟）。

## 备份内容与索引

- 共 **325** 个 `.apk`，按 feed 放在 `aarch64_cortex-a53/{base,luci,packages,securitymosdns}/`。
- 每个 feed 含重新生成的 `packages.adb` 与 `index.json`（已去掉上述残留包，并纳入 2026-12-05 新编的 clashoo / ZeroTier 等；源树里 11-28 的旧索引未直接使用）。
- `aarch64_cortex-a53/sha256sums` 为 OpenWrt 风格校验文件；本目录 `SHA256SUMS` 覆盖全部备份文件。
- `public-key.pem` 用于校验软件包与索引签名。私钥未纳入仓库。
- 未包含 `bin/targets` 下的旧固件镜像（那些是 11 月构建）。
- 空的 routing / telephony / video feed 目录未放入。

本备份不含订阅、节点列表或登录凭据。
