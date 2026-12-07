# Rules

- [`subconverter/`](subconverter/)：Subconverter 模板、策略组和规则集配置。
- [`substore/`](substore/)：Sub-Store 的 Mihomo 公共覆写和可选设备覆写。

两套服务共用 `subconverter/` 中的自定义规则列表；策略组及规则集引用分别维护，具体见 [`substore/README.md`](substore/README.md)。
