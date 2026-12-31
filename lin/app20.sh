# data 2026-12-30

port: 7890
socks-port: 7891
allow-lan: true
ipv6: true
mode: rule
log-level: error
tcp-concurrent: true
unified-delay: true
keep-alive-idle: 600
keep-alive-interval: 30
disable-keep-alive: false
external-controller: 0.0.0.0:9090
lan-allowed-ips:
  - 0.0.0.0/0
  - ::/0
skip-auth-prefixes:
  - 0.0.0.0/0
  - ::/0


dns:
  enable: true
  ipv6: true
  use-hosts: true
  respect-rules: true
  cache-algorithm: arc
  listen: 0.0.0.0:8053

  default-nameserver:
    - 223.5.5.5
    - 119.29.29.29

  proxy-server-nameserver:
    - https://dns.alidns.com/dns-query
    - https://doh.pub/dns-query

  nameserver:
    - https://dns.alidns.com/dns-query
    - https://doh.pub/dns-query

  hosts:
    'google.hk': google.com
    'google.com.hk': google.com
    'google.cn': google.com
    'www.google.cn': google.com
    '*.google.cn': google.com

  nameserver-policy:
    "+.google.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.claude.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.claude.ai":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.youtube.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.googlevideo.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.gvt1.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.gvt2.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.gvt3.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.ytimg.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.googleapis.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.googleusercontent.com":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
    "+.workers.dev":
      - https://dns.google/dns-query
      - https://dns.adguard-dns.com/dns-query
#    "geosite:cn,private":
#      - 223.5.5.5
#      - https://dns.alidns.com/dns-query
#      - https://doh.pub/dns-query

  fallback:
    - https://dns.google/dns-query
    - https://dns.adguard-dns.com/dns-query

  fallback-filter:
    geoip: true
    geoip-code: CN
#    geosite:
#      - gfw

    ipcidr:
      - 240.0.0.0/4
      - 0.0.0.0/32
      - 127.0.0.1/32
    domain:
      - '+.google.com'
      - '+.googleapis.com'
      - '+.youtube.com'
      - '+.appspot.com'
      - '+.telegram.com'
      - '+.facebook.com'
      - '+.twitter.com'
      - '+.x.com'
      - '+.blogger.com'
      - '+.gmail.com'
      - '+.gvt1.com'
      - '+.github.com'
      - '+.workers.dev'

enhanced-mode: fake-ip
fake-ip-filter:
    - "+.*"
    - "*.lan"
    - "localhost.ptlogin2.qq.com"
    - "+.push.apple.com"
    - "+.mijia.com"

experimental:
  quic-go-disable-gso: true
  quic-go-disable-ecn: true

sniffer:
  enable: true
  override-destination: true
  sniff:
    http: { ports: [80, 8080] }
    tls: { ports: [443, 8443] }
  skip-domain:
    - 'courier.push.apple.com'
    - 'Mijia Cloud'


proxy-providers:
#救火再开启  Vanic24-9PB-Git:
#    type: http
#    url: https://s.imgki.com/BgsOOzm
#    interval: 14463
#    health-check:
#      enable: false
#      interval: 3620
#      timeout: 6000
#      url: https://www.gstatic.com/generate_204
#救火再开启  132X2-Site:
#    type: http
#    url: https://s.imgki.com/XocsQmj
#    interval: 14435
#    health-check:
#      enable: false
#      interval: 3775
#      url: https://www.gstatic.com/generate_204
#救火再开启  Valvatacea-Git:
#    type: http
#    url: https://s.imgki.com/WKGC6Q9
#    interval: 14449
#    health-check:
#      enable: false
#      interval: 3785
#      url: https://www.gstatic.com/generate_204
#救火再开启  Firefoxmmx2-Git:
#    type: http
#    url: https://s.imgki.com/9F1XXfy
#    interval: 14456
#    health-check:
#      enable: false
#      interval: 3800
#      url: https://www.gstatic.com/generate_204
#救火再开启  iKuuu-Site-upd 24:
#    type: http
#    url: https://s.imgki.com/wfiZ8mg
#    interval: 14414
#    health-check:
#      enable: false
#      interval: 3665
#      url: https://www.gstatic.com/generate_204
#救火再开启  MyNode5:
#    type: http
#    url: https://v1.mk/A6upSuQ
#    interval: 86407
#    health-check:
#      enable: false
#      interval: 3735
#      url: https://www.gstatic.com/generate_204
#  Meng-Littlebais-Git:
#    type: http
#    url: https://s.imgki.com/8cqJvKX
#    interval: 14421
#    health-check:
#      enable: false
#      interval: 3670
#      url: https://www.gstatic.com/generate_204
#  JiangJiang-Site太多太杂通的不多:
#    type: http
#    url: https://s.imgki.com/wn3LHHA
#    interval: 43200
#    health-check:
#      enable: false
#      interval: 3605
#      url: https://www.gstatic.com/generate_204
#  RiPao-Git十几个全不通:
#    type: http
#    url: https://v1.mk/gUX6fUH
#    interval: 43207
#    health-check:
#      enable: false
#      interval: 3610
#      url: https://www.gstatic.com/generate_204
#  Free18-Git暂时停用723个:
#    type: http
#    url: https://v1.mk/BqrDxLy
#    interval: 43214
#    health-check:
#      enable: false
#      interval: 3615
#      url: https://www.gstatic.com/generate_204
#  pgkj0402 dapei太多不通130个暂时隐藏:
#    type: http
#    url: https://v1.mk/I2iGw2N
#    interval: 43221
#    health-check:
#      enable: false
#      interval: 3620
#      url: https://www.gstatic.com/generate_204
#  ts-sf-Git暂时停用85个:
#    type: http
#    url: https://v1.mk/enxRC1t
#    interval: 43382
#    health-check:
#      enable: false
#      interval: 3760
#      url: https://www.gstatic.com/generate_204
#  Peasoft-Git十几个都不通还是ripao:
#    type: http
#    url: https://suo.yt/DBwxJDR
#    interval: 43389
#    health-check:
#      enable: false
#      interval: 3765
#      url: https://www.gstatic.com/generate_204
#  itsyebekhe-Git共20个没通的:
#    type: http
#    url: https://v1.mk/cEV1C8m
#    interval: 43396
#    health-check:
#      enable: false
#      interval: 3770
#      url: https://www.gstatic.com/generate_204
#  Vanic24-8EB-Git维护经常混入出错暂时隐藏:
#    type: http
#    url: https://s.imgki.com/3lZemyQ
#    interval: 43445
#    health-check:
#      enable: false
#      interval: 3805
#      url: https://www.gstatic.com/generate_204
#  Leon406-a11-Git都不通125个还都中转还都ss:
#    type: http
#    url: https://s.imgki.com/XhwUw5X
#    interval: 43452
#    health-check:
#      enable: false
#      interval: 3810
#      url: https://www.gstatic.com/generate_204
#  ShuaiDaoYa-Git休假呢:
#    type: http
#    url: https://v1.mk/WYg2u6P
#    interval: 43424
#    health-check:
#      enable: false
#      interval: 3790
#      url: https://www.gstatic.com/generate_204
#  o00o抓的45个污染厉害:
#    type: http
#    url: https://v1.mk/C9zAjfj
#    interval: 43431
#    health-check:
#      enable: false
#      interval: 3795
#      url: https://www.gstatic.com/generate_204
#  Misaka-blog-Git很多280个都不通还ss:
#    type: http
#    url: https://v1.mk/tuntD1k
#    interval: 43361
#    health-check:
#      enable: false
#      interval: 3745
#      url: https://www.gstatic.com/generate_204
#  Mahdibland-Git暂时停用201个英国不通的多:
#    type: http
#    url: https://v1.mk/qHDu29Z
#    interval: 43368
#    health-check:
#      enable: false
#      interval: 3750
#      url: https://www.gstatic.com/generate_204
#  Q3dlaXpoaQ-Git特别多更新不勤不通:
#    type: http
#    url: https://suo.yt/UtgiGRS
#    interval: 43319
#    health-check:
#      enable: false
#      interval: 3705
#      url: https://www.gstatic.com/generate_204
#  ChenGaoPan-Git爬别人的zhangkai暂时隐藏:
#    type: http
#    url: https://s.subcsub.com/mtaeHb6
#    interval: 43263
#    health-check:
#      enable: false
#      interval: 3660
#      url: https://www.gstatic.com/generate_204
#  Xrayvip-Site很多100个都不通了vless:
#    type: http
#    url: https://s.imgki.com/cPzWgO9
#    interval: 43233
#    health-check:
#      enable: false
#      interval: 3630
#      url: https://www.gstatic.com/generate_204
#  ZhouRunFa-Git:
#    type: http
#    url: https://s.imgki.com/nHL6nVv
#    interval: 28821
#    health-check:
#      enable: false
#      interval: 3680
#      url: https://www.gstatic.com/generate_204
#  ChuanZhuo-Git都是转发不干净:
#    type: http
#    url: https://s.imgki.com/DCYoyot
#    interval: 28828
#    health-check:
#      enable: false
#      interval: 3690
#      url: https://www.gstatic.com/generate_204
#  go4sharing-Git十几个ss杂乱:
#    type: http
#    url: https://s.imgki.com/ygWru6f
#    interval: 28842
#    health-check:
#      enable: false
#      interval: 3710
#      url: https://www.gstatic.com/generate_204
#  PawDroid-CF-Git UPD 7h一些cross杂乱:
#    type: http
#    url: https://s.imgki.com/DOffMBA
#    interval: 25200
#    health-check:
#      enable: false
#      interval: 3715
#      url: https://www.gstatic.com/generate_204
#  Zhangkaiitugithub-PassCRO-Git十几个ss杂乱:
#    type: http
#    url: https://s.imgki.com/Ty4sWoo
#    interval: 28849
#    health-check:
#      enable: false
#      interval: 3720
#      url: https://www.gstatic.com/generate_204
#  Barabama-cfmem-Git好多:
#    type: http
#    url: https://s.imgki.com/yahKFvL
#    interval: 28856
#    health-check:
#      enable: false
#      interval: 3730
#      url: https://www.gstatic.com/generate_204
#  PuddinCat-Git十几个hy ss太杂:
#    type: http
#    url: https://s.imgki.com/OtnN7rU
#    interval: 28870
#    health-check:
#      enable: false
#      interval: 3740
#      url: https://www.gstatic.com/generate_204
#  Mfuu-Git一些cross杂乱:
#    type: http
#    url: https://s.imgki.com/lhHyGWy
#    interval: 28877
#    health-check:
#      enable: false
#      interval: 3755
#      url: https://www.gstatic.com/generate_204
  Anaer-Git:
    type: http
    url: https://s.imgki.com/2LobkRg
    interval: 86401
    health-check:
      enable: false
      interval: 3605
      timeout: 6000
      url: https://www.gstatic.com/generate_204
  ZhuhaiUK-Git:
    type: http
    url: https://s.imgki.com/SiR9aNj
    interval: 86407
    exclude-filter: (?i)hk
    health-check:
      enable: false
      interval: 3610
      timeout: 6000
      url: https://www.gstatic.com/generate_204
  Snakem982-Git:
    type: http
    url: https://s.imgki.com/EPUIxlN
    interval: 86414
    health-check:
      enable: false
      interval: 3615
      timeout: 6000
      url: https://www.gstatic.com/generate_204
  ShaoyouVIPx2-Git:
    type: http
    url: https://s.imgki.com/FavDsTK
#    url: https://s.imgki.com/mhNo1IQ
    interval: 86421
    exclude-filter: (?i)jp
    health-check:
      enable: false
      interval: 3620
      timeout: 6000
      url: https://www.gstatic.com/generate_204
  ssrsub-Git:
    type: http
    url: https://s.imgki.com/O6tvOB9
    interval: 86428
    exclude-filter: (?i)\[ss|socks|trojan|vmess|英国|加拿大|意大利|阿尔|牙|克|瑞|爱|利|希腊|卢森堡|越|韩|日本|印|🇭🇰|hk|法国 05
    health-check:
      enable: false
      interval: 3625
      timeout: 6000
      url: https://www.gstatic.com/generate_204
  own-Git:
    type: http
    url: https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/test/own
    interval: 172800
    health-check:
      enable: false
      interval: 3630
      timeout: 6000
      url: https://www.gstatic.com/generate_204
#  own-Neo:
#    type: http
#    url: https://iso9000out.neocities.org/lin/own
#    interval: 342800
#    health-check:
#      enable: false
#      interval: 3635
#      timeout: 6000
#      url: https://www.gstatic.com/generate_204
  MyClaudeX3:
    type: http
    #url: https://v1.mk/ACrtiMR
    url: https://v1.mk/JuY0UJB
    interval: 172000
    exclude-filter: (?i)0[13579]|1[13579]|2[13579]|3[13579]|4[13579]|sea-02|lax-04|sin-0[2468]|sin-1[0]|sjc-0[2]|fra-0[2]|域名-0[468]|域名-1[0248]|🇭🇰|🇨🇳
    health-check:
      enable: false
      interval: 3500
      timeout: 6000
      url: https://www.gstatic.com/generate_204


#错误｜
#正确|


proxy-groups:
  - name: 节点选择
    type: select
    proxies:
      - 自动选优
    hidden: true
    include-all-providers: true
    exclude-filter: (?i)\[ss|socks|trojan|vmess|机房|住宅|家宽|域名|电信|联通|移动|多线|其他|未知|重置|更新|下次|刷新|机场|剩余|电报|期|页|官网|交流|群组|账号|无法
  - name: 自动选优
    type: url-test
    url: https://www.gstatic.com/generate_204
    interval: 520
    timeout: 3000
    tolerance: 200
    max-failed-times: 3
    lazy: true
    include-all-providers: true
    exclude-filter: (?i)\[ss|socks|trojan|vmess|🇨🇳|中国|cn|china|其他|未知|重置|更新|下次|刷新|机场|剩余|电报|期|页|官网|交流|群组|账号|无法|域名|移动|电信|联通
    proxies:
      - WG-Dual-22241
      - WG-IPv6-Out
      - safe-02
      - safe-04
      - safe-06
      - safe-08
      - safe-10
      - safe-12
      - safe-14
      - safe-16
      - safe-18
  - name: 谷歌服务
    type: url-test
    url: https://www.gstatic.com/generate_204
    #url: https://api.openai.com/v1/models
    #expected-status: 401
    #url: https://generativelanguage.googleapis.com/v1beta/models
    #expected-status: 404
    #url: https://api.anthropic.com/v1/messages
    #expected-status: 200/401/405
    #url: https://chatgpt.com
    #expected-status: 200
    interval: 600
    timeout: 3000
    tolerance: 200
    max-failed-times: 3
    lazy: true
    include-all-providers: true
    filter: (?i)🇺🇸|美国|us|🇸🇬|新加坡|sg|🇫🇷|法国|fr|🇳🇱|荷兰|nl|🇩🇪|德国|de|域名|移动|电信|联通|wg
    exclude-filter: (?i)🇭🇰|🇨🇳|\[ss|socks|trojan|vmess|法国 06
  - name: 测试IP
    type: select
    proxies:
      - 全局直连
      - 节点选择
      - 谷歌服务
  - name: 国外媒体
    type: select
    proxies:
      - 节点选择
      - 自动选优
      - 全局直连
    hidden: true
  - name: 微软服务
    type: select
    proxies:
      - 全局直连
      - 节点选择
      - 自动选优
    hidden: true
  - name: 苹果服务
    type: select
    proxies:
      - 全局直连
      - 节点选择
      - 自动选优
    hidden: true
  - name: 广告过滤
    type: select
    proxies:
      - REJECT
      - DIRECT
    hidden: true
  - name: 全局直连
    type: select
    proxies:
      - DIRECT
      - 节点选择
      - 自动选优
    hidden: true
  - name: 全局拦截
    type: select
    proxies:
      - REJECT
      - DIRECT
    hidden: true
  - name: 漏网之鱼
    type: select
    proxies:
      - 全局直连
      - 节点选择
      - 谷歌服务


proxies:

  - {name: "WG-Dual-22241", type: wireguard, server: 148.59.165.6, port: 22241, private-key: "eE50TwDb/Did8kQTSU8PWxu+pFzryGgVyh02VvNk2EQ=", public-key: "nz050NU/FXDgFgFWn+58zrCaKFIKyawTYqYk0Y1N+hA=", ip: "100.64.214.174", ipv6: "2a11:6c7:f10:5f::2", udp: true, remote-dns-resolve: true, persistent-keepalive: 15}
  - {name: "WG-IPv6-Out", type: wireguard, server: 148.59.165.6, port: 22240, mtu: 1280, private-key: "6LQ4ILhyJH/GW87NzM1DfKT8DCurcGNlu+VAzhvRxUA=", public-key: "gs+IgtFa2EM3WjiqvB+WuCTghdfehCuzThZOqauSe1Y=", ipv6: "2a11:6c7:f09:888::2", udp: true, remote-dns-resolve: true, persistent-keepalive: 15}

  - {name: safe-02, server: raspy-voice-6f45.iso9000out.workers.dev, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-04, server: cloudflare.182682.xyz, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-06, server: cf.0sm.com, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-08, server: cf.090227.xyz, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-10, server: cfip.1323123.xyz, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-12, server: cnamefuckxxs.yuchen.icu, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-14, server: cloudflare-ip.mofashi.ltd, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-16, server: cdn.tzpro.xyz, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}
  - {name: safe-18, server: cf.877771.xyz, port: 80, type: vless, uuid: 277fa640-e8c7-4cc9-afe4-f1579c233b9a, tls: false, tfo: false, skip-cert-verify: true, network: ws, ws-opts: {path: "/?ed=2048", headers: {Host: raspy-voice-6f45.iso9000out.workers.dev}}, udp: true}



rule-providers:
  LocalAreaNetwork:
    type: http
    format: text
    interval: 86400
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/LocalAreaNetwork.list
    path: ./ruleset/LocalAreaNetwork.yaml
  SteamCN:
    type: http
    format: text
    interval: 86403
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Ruleset/SteamCN.list
    path: ./ruleset/SteamCN.yaml
  GoogleCN:
    type: http
    format: text
    interval: 86406
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/GoogleCN.list
    path: ./ruleset/GoogleCN.yaml
  ChinaDomain:
    type: http
    format: text
    interval: 86409
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/ChinaDomain.list
    path: ./ruleset/ChinaDomain.yaml
  ChinaCompanyIp:
    type: http
    format: text
    interval: 86412
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/ChinaCompanyIp.list
    path: ./ruleset/ChinaCompanyIp.yaml
  ProxyMedia:
    type: http
    format: text
    interval: 86415
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/ProxyMedia.list
    path: ./ruleset/ProxyMedia.yaml
  ProxyGFWlist:
    type: http
    format: text
    interval: 86418
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/ProxyGFWlist.list
    path: ./ruleset/ProxyGFWlist.yaml
  Telegram:
    type: http
    format: text
    interval: 86421
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Telegram.list
    path: ./ruleset/Telegram.yaml
  Apple:
    type: http
    format: text
    interval: 86424
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Apple.list
    path: ./ruleset/Apple.yaml
  Microsoft:
    type: http
    format: text
    interval: 86427
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Microsoft.list
    path: ./ruleset/Microsoft.yaml
  Applications:
    type: http
    format: yaml
    interval: 86430
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/Loyalsoldier/clash-rules/release/applications.txt
    path: ./ruleset/applications.yaml
  BanAD:
    type: http
    format: text
    interval: 86433
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/BanAD.list
    path: ./ruleset/BanAD.yaml
  BanProgramAD:
    type: http
    format: text
    interval: 86436
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/BanProgramAD.list
    path: ./ruleset/BanProgramAD.yaml
  Myrules:
    type: http
    format: text
    interval: 1203
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/Myrules.list
    path: ./ruleset/Myrules.yaml
  Myrulesbai:
    type: http
    format: text
    interval: 1206
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/Myrulesbai.list
    path: ./ruleset/Myrulesbai.yaml
  Mygoogle:
    type: http
    format: text
    interval: 1209
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/Mygoogle.list
    path: ./ruleset/Mygoogle.yaml
  Gemini:
    type: http
    format: text
    interval: 86439
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Ruleset/Gemini.list
    path: ./ruleset/Gemini.yaml
  Claude:
    type: http
    format: text
    interval: 86442
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Ruleset/Claude.list
    path: ./ruleset/Claude.yaml
  OpenAi:
    type: http
    format: text
    interval: 86445
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Ruleset/OpenAi.list
    path: ./ruleset/OpenAi.yaml
  AI:
    type: http
    format: text
    interval: 86448
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Ruleset/AI.list
    path: ./ruleset/AI.yaml
  ChangeIP:
    type: http
    format: text
    interval: 1212
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/ChangeIP.list
    path: ./ruleset/ChangeIP.yaml
  TestIP:
    type: http
    format: text
    interval: 1212
    behavior: classical
    url: https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/TestIP.list
    path: ./ruleset/TestIP.yaml
    




#--------------------------------------------------#
#  ProxyLite:
#    type: http
#    format: text
#    interval: 86400
#    behavior: classical
#    url: https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/ProxyLite.list
#    path: ./ruleset/ProxyLite.yaml
#--------------------------------------------------#
# https://gh-proxy.org/raw.githubusercontent.com/ACL4SSR/ACL4SSR/master/Clash/Ruleset/TikTok.list





rules:

  - GEOIP,LAN,全局直连,no-resolve
  - RULE-SET,LocalAreaNetwork,全局直连,no-resolve
  - RULE-SET,Myrulesbai,全局直连
  - RULE-SET,GoogleCN,全局直连
  - RULE-SET,Mygoogle,谷歌服务
  - RULE-SET,Myrules,节点选择
  - RULE-SET,ChangeIP,测试IP
  - RULE-SET,TestIP,测试IP
  - RULE-SET,BanAD,广告过滤
  - RULE-SET,BanProgramAD,广告过滤
#  - GEOSITE,category-ads-all,广告过滤
  - RULE-SET,OpenAi,谷歌服务
  - RULE-SET,Gemini,谷歌服务
  - RULE-SET,Claude,谷歌服务
  - RULE-SET,AI,谷歌服务
  - RULE-SET,Apple,苹果服务
  - RULE-SET,Microsoft,微软服务
  - RULE-SET,ProxyMedia,节点选择
  - RULE-SET,ProxyGFWlist,节点选择
#  - RULE-SET,ProxyLite,节点选择
  - RULE-SET,Telegram,节点选择
  - RULE-SET,SteamCN,全局直连
  - RULE-SET,ChinaDomain,全局直连
#  - GEOSITE,cn,全局直连
#  - GEOSITE,geolocation-cn,全局直连
  - RULE-SET,ChinaCompanyIp,全局直连,no-resolve
  - RULE-SET,Applications,全局直连
  - GEOIP,CN,全局直连,no-resolve
  - MATCH,漏网之鱼