# Rules

Subconverter 订阅模板、策略组、规则与 QuanX 重写资源。

- `subconverter/pref.toml`：服务配置；`all_base.tpl` 是原有多客户端默认模板。
- [Mihomo 独立配置](subconverter/profiles/readme.md)：常规、YTOO、Magisk。
- [`subconverter/rules/`](subconverter/rules/)：自定义规则，顺序和分流目标在 `subconverter/rulesets.toml` 维护。
- [`subconverter/quanx/`](subconverter/quanx/)：原 QuanX 重写和脚本，不提供单独的 QuanX 配置。
- `groups.toml`、`rename.toml`、`emoji.toml` 分别维护策略组、重命名和 Emoji。

普通 Mihomo 可继续用 `target=clash`，不加 `config`；QuanX 继续用原来的 `target=quanx` 订阅地址和参数。

> 兼容期保留 `subconverter/` 下旧的大写规则列表和 `QuantumultX/` 路径，方便未更新的客户端继续下载。新维护的资源使用小写路径。
