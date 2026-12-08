# Subconverter 独立配置

四个入口使用 Subconverter 原生 `config=`。每个 TOML 只指定自己的基础模板和公共配置；策略组、规则、重命名和 Emoji 仍统一维护在上一级目录。没有额外的服务或处理脚本。

| 配置 | `target` | `config` 文件 | 特有设置 |
| --- | --- | --- | --- |
| 常规 Mihomo | `clash` | `mihomo.toml` | 普通 DNS，不启用模块透明代理 |
| YTOO | `clash` | `ytoo.toml` | 独立的 DNS 例外、节点 DNS 和 `hosts` |
| Magisk | `clash` | `magisk.toml` | `redir-port: 9797`、`tproxy-port: 9898`、TUN、嗅探等模块设置 |
| Quantumult X | `quanx` | `quanx.toml` | 保留原 QX 的策略、规则与重写布局；公开模板不带个人证书 |

## 订阅链接

文件发布后使用 `/sub?target=<target>&url=<编码后的原订阅>&config=<编码后的配置 URL>`。配置 URL 用 `https://raw.githubusercontent.com/0honus0/Rules/refs/heads/master/subconverter/profiles/` 加表中的文件名，不固定到某次提交。`url` 和 `config` 分别 URL 编码一次。其他在用参数可以保留；`magisk=1`、`ytoo_dns=1` 和 `key=` 不用于新配置。想让 Mihomo 使用远程规则提供者时保留 `expand=false&classic=true`；规则展开模式也能用。旧的 `all_base.tpl` 入口不需要随这四份文件一并更换。

解析和下载时要核对预期配置字段，不能只看 HTTP 200：外部 `config` 没加载成功时，此版本可能退回默认配置。

## 验证范围

使用与线上一致的 Subconverter `v0.9.9-11fc7bf` 隔离验证。四份配置均使用同一份真实订阅快照，生成 18 个节点、10 个策略组。三份 Mihomo 配置在远程规则和展开规则模式下分别与旧输出逐字节相同，6/6 通过 Mihomo `v1.19.34` 的 `-t`；QuanX 的 20 个远程规则入口均返回非空正文，14 条重写的内容与顺序保持不变。还用两份不同的测试订阅验证了每份配置都使用请求传入的节点。

以下私有方案已用隔离 Nginx 验证，未变更线上配置。手机上的 Magisk 接管流量和 QuanX 导入、证书信任还需真机验证。

## 私有 Honus QuanX：默认带 MITM，不加 `key=`

不要把个人 P12/口令放在公开模板、全局模板变量、Git 或公开订阅响应里。若需要远程完整配置默认带证书，可用现有 NPM 的专用 HTTPS 路径：路径中的高熵随机令牌提供持有者访问，固定使用 Honus 的订阅和 `quanx.toml`，只在该路径的响应里补上 `[mitm]` 的两项。客户端使用这个私有地址，不需要追加查询参数。不复用曾经公开的证书；更换后在信任它的设备上重新导入和授权。

下面是 **NPM Proxy Host 的 server 级示例**，不是公开模板。替换令牌、上游地址、编码后的配置/订阅地址和证书占位符，仅在受控环境保存实际值。私有地址和证书都不能写入公共日志或缓存；如果用了 CDN，也要为该路径禁用缓存并限制访问日志。公开 `/sub` 不注入证书。

```nginx
location = /quanx-honus/RANDOM_BEARER_PLACEHOLDER {
    limit_except GET { deny all; }
    access_log off;

    # 不让客户端附加的查询参数改变固定上游请求。
    set $args "";
    proxy_pass http://127.0.0.1:25500/sub?target=quanx&config=QX_CONFIG_URL_ENCODED&url=HONUS_SOURCE_URL_ENCODED;
    proxy_set_header Accept-Encoding "";
    proxy_cache off;
    proxy_buffering off;
    proxy_hide_header Cache-Control;
    proxy_hide_header Expires;
    add_header Cache-Control "private, no-store" always;

    sub_filter_types text/plain;
    sub_filter_once on;
    sub_filter '[mitm]' '[mitm]\npassphrase = PRIVATE_PASSPHRASE_PLACEHOLDER\np12 = PRIVATE_P12_PLACEHOLDER';
}
```

上线前从实际客户端路径验证：正确私有路径不带 `key` 返回完整配置并包含预期证书，缺少或错误的令牌打不开，公开 `/sub` 的新 QuanX 配置不带证书。证书切换与关闭任何仍公开的旧模板，应单独安排。
