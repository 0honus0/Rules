// 保留旧 Subconverter 的段落顺序，不改变节点、策略组或规则的列表顺序。
const TOP_LEVEL_ORDER = [
  'mixed-port', 'socks-port', 'allow-lan', 'mode', 'ipv6', 'log-level',
  'external-controller',
  'redir-port', 'tproxy-port', 'bind-address', 'unified-delay', 'tcp-concurrent',
  'find-process-mode', 'external-ui', 'profile', 'sniffer', 'tun',
  'dns', 'hosts', 'proxies', 'proxy-groups', 'rule-providers', 'rules',
];

async function main(config) {
  if ($options?._req?.query?.ytoo_dns === '1') {
    const name = 'ytoo-dns';
    const body = await produceArtifact({
      type: 'file',
      name,
      file: {
        type: 'file',
        name,
        source: 'remote',
        url: 'https://raw.githubusercontent.com/0honus0/Rules/master/substore/ytoo-dns.yaml',
        ignoreFailedRemoteFile: 'disabled',
      },
      noFlow: true,
    });
    const override = ProxyUtils.yaml.safeLoad(body);
    const isMapping = (value) => value && typeof value === 'object' && !Array.isArray(value);
    if (!isMapping(override?.dns) || !isMapping(override?.hosts)) {
      throw new Error('YTOO DNS 覆写必须包含 dns 和 hosts');
    }
    config = {
      ...config,
      dns: { ...config.dns, ...override.dns },
      hosts: { ...config.hosts, ...override.hosts },
    };
  }

  const ordered = Object.fromEntries(TOP_LEVEL_ORDER
    .filter((key) => Object.prototype.hasOwnProperty.call(config, key))
    .map((key) => [key, config[key]]));

  return { ...ordered, ...config };
}