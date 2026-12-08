# Sub-Store 配置

## Mihomo 配置

这套配置与 `../subconverter/all_base.tpl` / `../subconverter/rulesets.toml` 并存，不修改原 Subconverter 服务。

- `mihomo.yaml`：公共配置模板，保留原转换器的端口、DNS、10 个策略组、规则源及匹配顺序；节点由 Sub-Store 的组合订阅注入。
- `magisk.yaml`：Magisk/KernelSU 模块专用的透明代理和 TUN 配置。
- `ytoo-dns.yaml`：YTOO 版专用的 DNS 和 `hosts` 覆写。

Sub-Store 分别分享三个完整的「Mihomo 配置」文件，都在最后一步从组合订阅 `honus` 替换 `proxies`：

- `honus-desktop`：远程 `mihomo.yaml` → 添加节点。
- `honus-ytoo`：本地 YAML 顺序占位 → 加载 `mihomo.yaml` → 覆写 `ytoo-dns.yaml` → 添加节点。
- `honus-magisk`：本地公共字段顺序占位 + 远程 `magisk.yaml`（本地优先合并）→ 加载 `mihomo.yaml` → 添加节点。

链接覆写直接指向 YAML，不运行自定义 JavaScript。两份本地占位只用来保留旧版输出顺序，公共值均从 `mihomo.yaml` 取得。

YTOO 是普通 Mihomo 加 DNS 和 `hosts` 覆写，使用独立分享，不需要 `magisk.yaml` 或 URL 参数。若要在 Magisk 上使用 YTOO DNS，可在现有 Magisk 配置的公共 YAML 之后再应用 `ytoo-dns.yaml`，不用另建 `magisk.yaml`。

远程配置地址使用 `master` 分支，不附加版本参数。仓库更新后按 GitHub 和 Sub-Store 的缓存周期生效。

`mihomo.yaml` 中的 `proxies: []` 是供 Sub-Store 填充的占位符；不要把它作为普通覆写直接应用于已有节点的配置，否则会清空节点。

修改分流：在 `mihomo.yaml` 的 `rule-providers` 单独维护规则源，在 `rules` 保持引用和先后顺序一致。每个远程规则源由 Mihomo 设备按 `interval` 下载；首次下载要求设备能访问对应网址。实际规则内容不包含在 Sub-Store 输出中。规则按从上到下的顺序匹配。

注意：`rulesets.toml` 只供原 Subconverter 使用；修改它不会自动同步到 `mihomo.yaml`，反之亦然。

## Quantumult X

- `quantumultx-base.conf` 提供通用、DNS 和策略组；`quantumultx-rules.conf` 提供分流和重写。两个片段都不含私有节点链接或证书。
- 节点由 Sub-Store 组合订阅 `honus` 提供；策略组通过资源标签 `Honus` 动态选择节点。
- 远程规则在 `quantumultx-rules.conf` 的 `[filter_remote]` 中管理，由 QuanX 直接下载；QuanX 使用原配置中的资源解析器转换规则，并通过 `force-policy` 指向原策略组。
- `honus-qx` 用「远程优先」依次合并公共基础配置、公共规则配置，最后追加本地 `[server_remote]` 和 `[mitm]`。不另建私有节点文件，节点依然从组合订阅更新。
- 规则由 QuanX 设备访问相应网址获取；修改规则源或策略后，须重新下载完整配置，规则列表内容更新则按资源的更新间隔获取。
- 规则解析器会去重，并移除原列表中的 `no-resolve`；不要将此描述为与原始规则字节完全一致。
- QuanX 的完整分享默认包含 Honus 的 MITM 证书，不需要额外参数。不要公开完整分享链接，也不要提交私有节点段或 `[mitm]` 内容。
