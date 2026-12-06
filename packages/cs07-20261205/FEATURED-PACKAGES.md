# Featured packages (packages-only compile 2026-12-05 Asia/Shanghai)

Kernel: **6.18.64** (unchanged; NSS patches still conflict with jumping to 6.18.65)
Base: VIKINGYFY/immortalwrt `main` `f9b0ce7` (still NSS HEAD; `owrt` is PPE)
Profile: jdcloud_re-cs-07-12m · wired NSS only · no ath11k/wpad

## Config deltas vs 2026-11-28 image

| Change | Package | Was | Now |
|--------|---------|-----|-----|
| Remove 应用过滤 | luci-app-appfilter, appfilter, kmod-oaf, luci-i18n-appfilter-zh-cn | =y | not set |
| Remove eMMC健康检测 | luci-app-emmc-health | =y | not set |
| Remove ordinary WOL | luci-app-wol (+ luci-i18n-wol-zh-cn) | =y | not set |
| Keep 超级网络唤醒 | luci-app-wolultra (+ luci-i18n-wolultra-zh-cn) | =y | =y |
| Add ZeroTier | zerotier, luci-app-zerotier, luci-i18n-zerotier-zh-cn | not set | =y |
| mmc-utils | still =y (CLI only; not the eMMC health LuCI app) | =y | =y |

## Versions (from built `.apk` / config)

| Package | Version |
|---------|---------|
| clashoo / luci-app-clashoo | 2026.11.29.1.19.34-r2 / 1.32.1-r1 (updated from 2026.11.12…-r5 / 1.32.0-r3; local Go security patches kept as PKG_RELEASE+1) |
| mosdns / luci-app-mosdns | 5.3.4-r16 / 1.7.15-r1 |
| luci-app-passwall / xray-core | 26.11.23-r1 / 26.11.9-r1 |
| nginx-ssl | 1.30.8-r1 |
| libopenssl3 / openssl-util | 3.5.9-r2 (12 security backports kept; upstream 3.5.10 exists since 2026-12-01 but not bumped this run) |
| smartdns / smartdns-ui | 48.5-r1 |
| adguardhome | 1.0.0-r2 |
| tailscale | 1.104.7-r3 |
| phantun | 0.8.1-r1 |
| tower / luci-app-tower | 1.1.7-r1 / 2026.11.05-r5 |
| honk / luci-app-honk | 2026.11.26-r2 / 2026.11.26-r1 (still not enabled at boot by default) |
| ddns-go | 6.18.0-r1 |
| ttyd | 1.7.7-r1 |
| haproxy | 3.4.9-r1 |
| luci-theme-argon | 3.1.4-r20261113 |
| zerotier / luci-app-zerotier | **1.16.2-r1** / **26.328.10257~6839c87** (+ zh-cn) |
| luci-app-wolultra | 20261016-r1 (+ zh-cn) |
| luci-app-arpbind / autoreboot / diskman / pbr / samba4 / sqm+nss / statistics / upnp / wechatpush / easytier / watchdog / bandix / lucky / quickfile | same as 2026-11-28 set (still selected) |
| curl | 8.23.0-r2 |
| jsonfilter | 2026.03.16~b9034210-r1 |
| hexdump | busybox (`CONFIG_BUSYBOX_DEFAULT_HEXDUMP=y`) |
| LuCI version string | `26.328.10257~6839c87 (2026-12-05) compiled by grok bot` |

## Packing

Skipped. No new `.bin` written today. Old bins remain under `bin/targets/...` from 2026-11-25/28 only.

Firmware image packing was skipped on 2026-12-05. When packing later, run `make -j6 package/install target/install V=s` in the build tree (`make package/cleanup` already wiped `root-qualcommax` so deselected packages will not linger).
