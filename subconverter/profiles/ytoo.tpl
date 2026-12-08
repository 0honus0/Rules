# YTOO · DNS 与 hosts

mixed-port: {{ default(global.clash.http_port, "7890") }}
socks-port: {{ default(global.clash.socks_port, "7891") }}
allow-lan: {{ default(global.clash.allow_lan, "true") }}
mode: Rule
ipv6: false
log-level: {{ default(global.clash.log_level, "info") }}
external-controller: {{ default(global.clash.external_controller, "127.0.0.1:9090") }}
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

    # YTOO-only: media, music, game, speed-test and CDN exceptions
    - music.163.com
    - "*.music.163.com"
    - "*.126.net"
    - musicapi.taihe.com
    - music.taihe.com
    - songsearch.kugou.com
    - trackercdn.kugou.com
    - "*.kuwo.cn"
    - api-jooxtt.sanook.com
    - api.joox.com
    - y.qq.com
    - "*.y.qq.com"
    - streamoc.music.tc.qq.com
    - mobileoc.music.tc.qq.com
    - isure.stream.qqmusic.qq.com
    - dl.stream.qqmusic.qq.com
    - aqqmusic.tc.qq.com
    - amobile.music.tc.qq.com
    - localhost.ptlogin2.qq.com
    - "*.xiami.com"
    - "*.music.migu.cn"
    - music.migu.cn
    - +.wotgame.cn
    - +.wggames.cn
    - +.wowsgame.cn
    - +.wargaming.net
    - "*.*.*.srv.nintendo.net"
    - "*.*.stun.playstation.net"
    - xbox.*.*.microsoft.com
    - "*.*.xboxlive.com"
    - "*.ipv6.microsoft.com"
    - teredo.*.*.*
    - teredo.*.*
    - speedtest.cros.wr.pvp.net
    - +.jjvip8.com
    - www.douyu.com
    - activityapi.huya.com
    - activityapi.huya.com.w.cdngslb.com
    - www.bilibili.com
    - api.bilibili.com
    - a.w.bilicdn1.com
    - +.163cdn-ai.com

  nameserver:
    - 119.29.29.29
    - 223.5.5.5
    - tls://119.29.29.29
    - tls://223.5.5.5
    - https://doh.pub/dns-query
    - https://dns.alidns.com/dns-query

  # YTOO: resolve CDN aliases through the local mihomo DNS listener.
  proxy-server-nameserver:
    - udp://127.0.0.1:1053

hosts:
  a1973dd7-a509.163cdn-ai.com: 28b67842-59fb-11f.163cdn-ai.com
  aexbjbgp01.163cdn-ai.com: dd315eaa-59f5-11f1.163cdn-ai.com
  aexgzbgp01.163cdn-ai.com: dd315eaa-59f5-11f2.163cdn-ai.com
  aexshbgp01.163cdn-ai.com: dd315eaa-59f5-11f3.163cdn-ai.com
{% if local.clash.new_field_name == "true" %}
proxies: ~
proxy-groups: ~
rules: ~
{% else %}
Proxy: ~
Proxy Group: ~
Rule: ~
{% endif %}
