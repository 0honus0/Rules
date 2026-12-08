# Rules

Subconverter 订阅模板、策略组、规则与 QuanX 重写资源。

- `subconverter/pref.toml`：服务配置；`all_base.tpl` 是多客户端默认模板。
- [Mihomo 独立配置](subconverter/profiles/readme.md)：常规、YTOO、Magisk。
- [`subconverter/rules/`](subconverter/rules/)：自定义规则，顺序和分流目标在 `subconverter/rulesets.toml` 维护。
- [`subconverter/quanx/`](subconverter/quanx/)：原 QuanX 重写和脚本，不提供单独的 QuanX 配置。
- `groups.toml`、`rename.toml`、`emoji.toml` 分别维护策略组、重命名和 Emoji。

普通 Mihomo 可继续用 `target=clash`，不加 `config`；YTOO 和 Magisk 通过 `config=` 选择各自的配置。QuanX 继续用原来的 `target=quanx` 入口。

> 规则、重写和脚本统一使用小写路径。如果客户端仍请求旧资源地址，用原订阅链接重新下载一次配置，订阅地址不用改。
