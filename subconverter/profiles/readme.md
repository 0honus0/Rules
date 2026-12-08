# Mihomo 独立配置

Subconverter 的三个 Mihomo 配置使用原生 `config=`，共享策略组、规则、重命名与 Emoji，不依赖额外服务或处理脚本。

| 配置 | `config` 文件 | 特有设置 |
| --- | --- | --- |
| 常规 Mihomo | [`mihomo.toml`](mihomo.toml) | 普通 DNS，不启用模块透明代理 |
| YTOO | [`ytoo.toml`](ytoo.toml) | 独立的 DNS 例外、节点 DNS 和 `hosts` |
| Magisk | [`magisk.toml`](magisk.toml) | 模块透明代理、TUN、嗅探等设置 |

使用 `/sub?target=clash&url=<编码后的原订阅>&config=<编码后的配置 URL>`。配置 URL 为 `https://raw.githubusercontent.com/0honus0/Rules/refs/heads/master/subconverter/profiles/` 加表中的文件名，随 `master` 更新。

- `url` 和 `config` 分别编码一次。YTOO 和 Magisk 只通过 `config=` 选择，旧的变体开关不再生效。
- 默认普通 Mihomo 可省略 `config`。如需规则提供者，使用 `expand=false&classic=true`；也可沿用原有的展开规则方式。
- QuanX 继续使用原 `target=quanx` 入口和普通 DNS，不使用本目录的 `config=`。

验证时除了 HTTP 状态，还要核对配置里的 DNS、节点、策略组和规则。外部配置取不到时，转换器可能退回默认模板。
