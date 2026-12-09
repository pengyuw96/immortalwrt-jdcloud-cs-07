# ImmortalWrt JDCloud RE-CS-07 (12 MiB) · 2026-12-10

**2026-12-10** (Asia/Taipei, UTC+8) · **compiled by grok bot**

Target **qualcommax/ipq60xx** · device **jdcloud_re-cs-07** · profile **jdcloud_re-cs-07-12m** · squashfs · wired NSS/ECM, **no Wi-Fi**.

Packages-only work from earlier today was packed into this image. Static checks and hashes only. **Not flashed** and **not boot-tested** on a device.

## Build identity

| Item | Value |
|------|-------|
| Base | VIKINGYFY/immortalwrt `main` `f9b0ce7` (NSS branch) |
| Version | SNAPSHOT `r0-f9b0ce7` |
| Kernel | Linux **6.18.64** · 12 MiB HLOS layout · compat **2.0** |
| LuCI | `26.328.10257~6839c87 (2026-12-10) compiled by grok bot` |

## Artifacts

| File | Size | SHA256 |
|------|------|--------|
| `immortalwrt-qualcommax-ipq60xx-jdcloud_re-cs-07-12m-squashfs-sysupgrade.bin` | **129,977,066** bytes | `7857c6304d2e0d3602f6f3e1e04edc7328bec703a88b40e362fa5e134b056c47` |

Only the sysupgrade image is attached (same as the 2026-11-28 12 MiB release). Use it only on a device that already has the **12 MiB HLOS GPT layout** and a compatible U-Boot. **Do not force it onto a 6 MiB layout.**

## Package changes vs 2026-11-28 / 2026-12-05 packages set

### Removed from image
- tower / luci-app-tower
- honk / luci-app-honk
- lucky / luci-app-lucky
- KMS: vlmcsd / luci-app-vlmcsd
- Tailscale
- (still absent) appfilter / eMMC health LuCI / ordinary luci-app-wol / luci-app-store

### Added
| Package | Version | Source |
|---------|---------|--------|
| luci-app-uugamebooster (+ zh-cn) | 2.6-r1 | xiaodoudou/luci-app-uugamebooster (aarch64; downloads vendor binary at runtime) |
| luci-app-device-gateway | 1.0.0-r1 | huladabang/luci-app-device-gateway |
| luci-app-transmission (+ zh-cn) | 26.328… | feeds/luci |
| transmission-daemon / cli / remote | 4.1.3-r3 | feeds/packages |
| transmission-web-control | 2024.04.08~f02a47af-r1 | required by luci-app-transmission |

### Kept / refreshed
| Package | Version |
|---------|---------|
| zerotier / luci-app-zerotier / zh-cn | **1.16.2-r1** |
| dnsmasq-full | **2.93-r17** |
| adguardhome | **1.0.2-r1** |
| ddns-go | **6.18.1-r1** |
| luci-app-passwall | **26.12.1-r1** |
| luci-app-wolultra | 20261016-r1 |
| wired NSS | enabled |

## Kernel security backports (still on 6.18.64; no bump to 6.18.65+)

NSS wired acceleration patches do not apply cleanly past 6.18.64, so the kernel version is unchanged. These fixes were cherry-picked into `target/linux/generic/pending-6.18/`:

| Patch | CVE / topic | Upstream |
|-------|-------------|----------|
| 990 | **CVE-2026-139281** IPv6 conntrack nexthdr offset truncation | 6.18.65 (c6168a32…) |
| 991 | TCP fastreuse cache init on first bind | 6.18.65 |
| 992 | TCP-AO/MD5 authentication bypass hardening | 6.18.66 |
| 993 | **CVE-2026-143532** SO_REUSEPORT bind-cache port hijack | 6.18.67 |

## Extra package tree

Featured / full `apk` set for this build is also stored in-repo at `packages/cs07-20261210/` (git files, not a Release asset).

## Notes
- UU Game Booster ships no accelerator binary; it downloads the official aarch64 build on first start.
- device-gateway needs dnsmasq DHCP tags (this image uses dnsmasq-full).
