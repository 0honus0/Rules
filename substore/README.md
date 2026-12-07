# Sub-Store 配置

## Mihomo 覆写

这套配置与 `../subconverter/all_base.tpl` / `../subconverter/rulesets.toml` 并存，不修改原 Subconverter 服务。

- `mihomo.yaml`：原转换器的公共端口、DNS、10 个策略组，以及原有规则源和匹配顺序。Sub-Store 的组合订阅负责提供节点。
- `magisk.yaml`：Magisk/KernelSU 模块的增量配置，在 `mihomo.yaml` 之后应用。
- `ytoo-dns.yaml`：可选；在 `mihomo.yaml` 后应用，效果对应原来的 `ytoo_dns=1`。

Sub-Store 的「Mihomo 配置」来源选择组合订阅，添加「脚本操作 → 链接」并按顺序填写覆写 YAML 的 raw 链接：

- 桌面：`mihomo.yaml`。
- Magisk：`mihomo.yaml` → `magisk.yaml`。
- 需要 YTOO DNS 时再添加 `ytoo-dns.yaml`；新的分享链接不自动识别旧的 `ytoo_dns` 请求参数。

修改分流：在 `mihomo.yaml` 的 `rule-providers` 单独维护规则源，在 `rules` 保持引用和先后顺序一致。每个远程规则源由 Mihomo 设备按 `interval` 下载；首次下载要求设备能访问对应网址。实际规则内容不包含在 Sub-Store 输出中。规则按从上到下的顺序匹配。

注意：`rulesets.toml` 只供原 Subconverter 使用；修改它不会自动同步到 `mihomo.yaml`，反之亦然。

## Quantumult X

- `quantumultx.conf` 是不含节点或分享凭据的公共基础配置，沿用原有 DNS、本地规则和重写。
- 节点由 Sub-Store 组合订阅 `honus` 提供；策略组通过资源标签 `Honus` 动态选择节点。
- 远程规则在 `quantumultx.conf` 的 `[filter_remote]` 中管理，由 QuanX 直接下载；QuanX 使用原配置中的资源解析器转换规则，并通过 `force-policy` 指向原策略组。
- 在 Sub-Store 的 `honus-qx` 文件中，远程来源指向 `quantumultx.conf`，私有本地内容仅追加 `[server_remote]` 节点订阅。不要把含分享令牌的本地内容提交到公开仓库。
- 规则由 QuanX 设备访问相应网址获取；修改规则源或策略后，须重新下载完整配置，规则列表内容更新则按资源的更新间隔获取。
- 规则解析器会去重，并移除原列表中的 `no-resolve`；不要将此描述为与原始规则字节完全一致。
- `quantumultx.conf` 不包含 MITM 证书；是否启用 MITM 由使用者另行配置。
