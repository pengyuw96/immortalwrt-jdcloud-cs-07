# ImmortalWrt JDCloud RE-CS-07

<p align="center">
  <img alt="ImmortalWrt" src="https://img.shields.io/badge/ImmortalWrt-SNAPSHOT-blue?style=flat-square" />
  <img alt="Kernel" src="https://img.shields.io/badge/Kernel-6.18.52-green?style=flat-square" />
  <img alt="Date" src="https://img.shields.io/badge/2026--10--04-orange?style=flat-square" />
  <img alt="Author" src="https://img.shields.io/badge/compiled%20by-grok%20bot-purple?style=flat-square" />
</p>

面向 **JDCloud RE-CS-07**（`qualcommax/ipq60xx`，`jdcloud,re-cs-07`）的 ImmortalWrt 镜像。

**2026-10-04** · **compiled by grok bot**

**下载：** [Releases](https://github.com/pengyuw96/immortalwrt-jdcloud-cs-07/releases)（软件包版本与源码引用见 Release 正文）

## 构建摘要

| 项目 | 值 |
|------|-----|
| 来源 | [VIKINGYFY/immortalwrt](https://github.com/VIKINGYFY/immortalwrt) [`0fb9b10`](https://github.com/VIKINGYFY/immortalwrt/commit/0fb9b10cb9df51fb076470e1dd93d1c30dd89d83) |
| 版本 | SNAPSHOT `r0-0fb9b10`（不是官方 25.12.x） |
| 内核 | Linux 6.18.52 |
| 目标 | qualcommax/ipq60xx · `jdcloud_re-cs-07` · squashfs |
| 编译日期 | **2026-10-04**（Asia/Shanghai） |
| 作者 | **compiled by grok bot** |
| 额外软件包 | [VIKINGYFY/packages](https://github.com/VIKINGYFY/packages) |

## 刷写

- 已在兼容的 OpenWrt / ImmortalWrt 上，用本 Release 的 **sysupgrade**（`*-squashfs-sysupgrade.bin`）。
- 从京东云原厂系统首次刷入才用 **factory**（`*-squashfs-factory.bin`）。本次 Release 只附带带 LuCI 署名的 sysupgrade。
- 本镜像 **不含 Wi‑Fi（ath11k）**。刷写前核对型号 **RE-CS-07**。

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
      <sub>2026-10-04 · 构建与仓库</sub>
    </td>
  </tr>
</table>

## 许可

预编译产物，版权归各上游项目。仅供自有设备使用。
