# Magisk · 模块透明代理

mixed-port: {{ default(global.clash.http_port, "7890") }}
socks-port: {{ default(global.clash.socks_port, "7891") }}
allow-lan: {{ default(global.clash.allow_lan, "true") }}
mode: Rule
ipv6: false
log-level: {{ default(global.clash.log_level, "info") }}
external-controller: {{ default(global.clash.external_controller, "127.0.0.1:9090") }}
redir-port: 9797
tproxy-port: 9898
bind-address: '*'
unified-delay: false
tcp-concurrent: true
find-process-mode: always
external-ui: ./dashboard

profile:
  store-selected: true
  store-fake-ip: true

sniffer:
  enable: true
  override-destination: false
  sniff:
    HTTP:
      ports: [80, 8080-8880]
      override-destination: true
    TLS:
      ports: [443, 8443]
    QUIC:
      ports: [443, 8443]

tun:
  enable: true
  device: meta
  stack: gvisor
  dns-hijack: [any:53, tcp://any:53]
  udp-timeout: 300
  auto-route: true
  auto-redirect: false
  auto-detect-interface: true
  strict-route: false
dns:
  enable: true
  ipv6: false
  listen: 127.0.0.1:1053
  use-hosts: true
  enhanced-mode: fake-ip
  use-system-hosts: false
  fake-ip-filter:
    # Common: local/LAN domains
    - "*.lan"
    - "*.localdomain"
    - "*.example"
    - "*.invalid"
    - "*.localhost"
    - "*.test"
    - "*.local"
    - "*.home.arpa"
    # Common: time synchronization and NTP
    - time.*.com
    - time.*.gov
    - time.*.edu.cn
    - time.*.apple.com
    - time1.*.com
    - time2.*.com
    - time3.*.com
    - time4.*.com
    - time5.*.com
    - time6.*.com
    - time7.*.com
    - ntp.*.com
    - ntp1.*.com
    - ntp2.*.com
    - ntp3.*.com
    - ntp4.*.com
    - ntp5.*.com
    - ntp6.*.com
    - ntp7.*.com
    - "*.time.edu.cn"
    - "*.ntp.org.cn"
    - +.pool.ntp.org
    - time1.cloud.tencent.com
    # Common: STUN
    - stun.*.*
    - stun.*.*.*
    # Common: Apple and Windows connectivity checks
    - swscan.apple.com
    - mesu.apple.com
    - "*.msftconnecttest.com"
    - "*.msftncsi.com"


  nameserver:
    - 119.29.29.29
    - 223.5.5.5
    - tls://119.29.29.29
    - tls://223.5.5.5
    - https://doh.pub/dns-query
    - https://dns.alidns.com/dns-query

  # Normal subscription: resolve proxy servers directly through public DNS.
  proxy-server-nameserver:
    - 119.29.29.29
    - 223.5.5.5

{% if local.clash.new_field_name == "true" %}
proxies: ~
proxy-groups: ~
rules: ~
{% else %}
Proxy: ~
Proxy Group: ~
Rule: ~
{% endif %}
