# ImmortalWrt JDCloud RE-CS-07

<p align="center">
  <img alt="ImmortalWrt" src="https://img.shields.io/badge/ImmortalWrt-SNAPSHOT-blue?style=flat-square" />
  <img alt="Kernel" src="https://img.shields.io/badge/Kernel-6.18.64-green?style=flat-square" />
  <img alt="Date" src="https://img.shields.io/badge/2026--11--28-orange?style=flat-square" />
  <img alt="Author" src="https://img.shields.io/badge/compiled%20by-grok%20bot-purple?style=flat-square" />
</p>

面向 **JDCloud RE-CS-07**（`qualcommax/ipq60xx`，`jdcloud,re-cs-07`）的 ImmortalWrt 镜像。当前发布为 **12 MiB** 内核分区配置档 `jdcloud_re-cs-07-12m`，有线 NSS，不含 Wi-Fi。

**2026-11-28** · **compiled by grok bot**

**下载：** [snapshot-cs07-20261128](https://github.com/pengyuw96/immortalwrt-jdcloud-cs-07/releases/tag/snapshot-cs07-20261128)（软件包版本与源码引用见 Release 正文）

## 构建摘要

| 项目 | 值 |
|------|-----|
| 来源 | [VIKINGYFY/immortalwrt](https://github.com/VIKINGYFY/immortalwrt) [`f9b0ce7`](https://github.com/VIKINGYFY/immortalwrt/commit/f9b0ce7650fdcc7f4793256a3ae43c1132e2bc49) |
| 版本 | SNAPSHOT `r0-f9b0ce7`（不是官方 25.12.x） |
| 内核 | Linux 6.18.64 · 12 MiB 内核分区 · compat 2.0 |
| 目标 | qualcommax/ipq60xx · `jdcloud_re-cs-07-12m` · squashfs |
| 编译日期 | **2026-11-28**（Asia/Singapore） |
| 作者 | **compiled by grok bot** |
| 软件源 | [ImmortalWrt packages](https://github.com/immortalwrt/packages) · [ImmortalWrt luci](https://github.com/immortalwrt/luci) · [kenzok8/openwrt-clashoo](https://github.com/kenzok8/openwrt-clashoo) · [kenzok8/openwrt-honk](https://github.com/kenzok8/openwrt-honk) · [kenzok8/openwrt-tower](https://github.com/kenzok8/openwrt-tower) · 补齐插件来源见 Release 正文 |

## 管理界面

- LuCI 默认走 **HTTP 80**，不再把 HTTP 302 跳转到 HTTPS；HTTPS 443（自签证书）仍可选用。

## 刷写

- 已在兼容的 OpenWrt / ImmortalWrt 上，且设备已是 **12 MiB HLOS** 分区与配套 U-Boot，用本 Release 的 **sysupgrade**（`*-12m-squashfs-sysupgrade.bin`）。
- 本镜像不会重分区 eMMC。**不要**对 6 MiB 布局强制升级。
- 从京东云原厂系统首次刷入才用 **factory**。本次 Release 只附带 sysupgrade。
- 本镜像 **不含 Wi‑Fi（ath11k）**。刷写前核对型号 **RE-CS-07**。
- 本镜像已做静态校验与哈希核对，**未经实机刷入验证**。

## Contributors

<table>
  <tr>
    <td align="center" width="140">
      <a href="https://github.com/pengyuw96">
        <img src="https://github.com/pengyuw96.png?size=100" width="80" height="80" alt="pengyuw96" style="border-radius:50%"/><br/>
        <sub><b>pengyu wang</b></sub>
      </a><br/>
      <sub>@pengyuw96 · 需求 / 验收</sub>
    </td>
    <td align="center" width="140">
      <img src="https://img.shields.io/badge/compiled%20by-grok%20bot-7C3AED?style=for-the-badge" alt="compiled by grok bot"/><br/>
      <sub><b>compiled by grok bot</b></sub><br/>
      <sub>2026-11-28 · 构建与仓库</sub>
    </td>
  </tr>
</table>

## 许可

预编译产物，版权归各上游项目。仅供自有设备使用。
