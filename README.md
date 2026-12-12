# ImmortalWrt JDCloud RE-CS-07

**[下载 2026-12-12 固件与 SHA256SUMS](https://github.com/pengyuw96/immortalwrt-jdcloud-cs-07/releases/tag/snapshot-cs07-20261212)** · Linux 6.18.67 · 有线 NSS · 12 MiB HLOS

> [!WARNING]
> 本版缺少 `tailscale` 和 `tailscaled`，Vantage 面板无法单独建立隧道。依赖远程管理或子网路由的用户请暂缓升级。请勿在 6 MiB 布局上强刷。

## 安全修复

### Linux 6.18.67 上游网络栈

以下条目来自 [Linux 6.18.67 稳定版变更日志](https://www.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.18.67)。按上游提交追踪，未对本机逐项复现漏洞或确认 CVE 编号。

| 修复点 | 影响与处理 |
|---|---|
| [IPv6 GRO 越界读取](https://git.kernel.org/linus/050f2adb60434a2b4dee2cf3350269379a32cf72) | 限制接收聚合时解析的扩展头数量，避免头部偏移截断后越界读取。 |
| [IPv6 SYN Cookie 地址初始化](https://git.kernel.org/linus/7411fb1929075884648e9db0b9ec7e424c095185) | 初始化请求套接字地址字段，避免跟踪接口读取未初始化内存，以及原生 IPv6 连接被误判为 IPv4 映射连接。 |

### 本地构建脚本

- **EasyTier** 在组装根文件系统时跳过宿主环境的配置恢复逻辑，避免误删或覆盖构建机上的同名配置。
- **UU 游戏加速器** 在交叉安装阶段跳过针对宿主绝对路径的权限修改。两个插件所需的执行权限均在打包前设置，修复了 `package/install` 失败。

上述脚本修复保护构建环境，不代表修复了路由器上的远程执行漏洞。

## Linux 6.18.67 有线 NSS 移植

[12 月 10 日版本](https://github.com/pengyuw96/immortalwrt-jdcloud-cs-07/releases/tag/snapshot-cs07-20261210-luci) 记录了有线 NSS 补丁在 6.18.64 之后无法直接应用的问题。本次已将 IPQ60xx 有线 NSS 组件适配到 6.18.67，完成编译和镜像封装。

- **数据通路**：SSDK、NSS DP、NSS Core、ECM 和 NSS 微码。保留 PPPoE、VLAN、网桥、Qdisc 与 SQM 支持。
- **无线范围**：关闭 ATH11K NSS、Wi-Fi Offload 和 Mesh Manager，未打包 ath11k 驱动。
- **验证边界**：已核对镜像内核、模块与 SHA-256，并有一台设备升级成功。未验证所有流量的硬件卸载命中率或吞吐量。第三方内核模块需匹配本次构建的内核 ABI，勿混用 6.18.64 的 kmod。

## 构建与刷写

- 基线为 [VIKINGYFY/immortalwrt f9b0ce7](https://github.com/VIKINGYFY/immortalwrt/commit/f9b0ce7650fdcc7f4793256a3ae43c1132e2bc49)，镜像版本为 `r42672+2020-f9b0ce7650`。本仓库发布预编译产物，上游基线不含全部本地适配。
- 目标为 `qualcommax/ipq60xx`，配置档为 `jdcloud_re-cs-07-12m`，SquashFS，兼容版本 2.0。内核 FIT 占 7,671,060 字节。
- 仅提供 sysupgrade。先备份配置、核对 SHA-256，确认已有 12 MiB HLOS 分区与兼容 U-Boot。本镜像不会重新分区。请在可信局域网内完成首次管理并设置强密码。

<details>
<summary>2026-11-28 历史构建与软件源</summary>

## 构建摘要

| 项目 | 值 |
|------|-----|
| 来源 | [VIKINGYFY/immortalwrt](https://github.com/VIKINGYFY/immortalwrt) [`f9b0ce7`](https://github.com/VIKINGYFY/immortalwrt/commit/f9b0ce7650fdcc7f4793256a3ae43c1132e2bc49) |
| 版本 | SNAPSHOT `r0-f9b0ce7`（不是官方 25.12.x） |
| 内核 | Linux 6.18.64 · 12 MiB 内核分区 · compat 2.0 |
| 目标 | qualcommax/ipq60xx · `jdcloud_re-cs-07-12m` · squashfs |
| 编译日期 | **2026-11-28**（Asia/Singapore） |
| 作者 | **compiled by grok bot** |
| 软件源 | [ImmortalWrt packages](https://github.com/immortalwrt/packages) · [ImmortalWrt luci](https://github.com/immortalwrt/luci) · [kenzok8/openwrt-clashoo](https://github.com/kenzok8/openwrt-clashoo) · [kenzok8/openwrt-honk](https://github.com/kenzok8/openwrt-honk) · [kenzok8/openwrt-tower](https://github.com/kenzok8/openwrt-tower) · [历史 Release](https://github.com/pengyuw96/immortalwrt-jdcloud-cs-07/releases/tag/snapshot-cs07-20261128) |


</details>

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
