#!/bin/sh
# PowerFi complete package v3.2 (walang secret)
chmod +x /usr/sbin/piso /usr/sbin/pisod /usr/sbin/piso-net /usr/sbin/piso-clean /etc/init.d/pisowifi /www/piso/cgi-bin/* 2>/dev/null
mkdir -p /usr/share/pisowifi /etc/pisowifi
[ -f /usr/share/pisowifi/lic.sh ] && grep '^SECRET=.' /usr/share/pisowifi/lic.sh | head -1 > /tmp/pf.oldsecret
if [ ! -f /usr/share/pisowifi/auth.sh ]; then
cat > /tmp/pf.b64 <<'B'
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
B
ucode -e 'print(b64dec(trim(require("fs").readfile("/tmp/pf.b64"))))' | gunzip | tar -x -C /
sh /tmp/pfsetup.sh >/root/powerfi-base.log 2>&1
fi
(
#!/bin/sh
# PowerFi 1.3: sidebar, remote fix, NodeMCU auto-bind, auto-clean, logs, WAN
A=/www/piso/admin/index.sh; C=/etc/pisowifi/config; S=/usr/sbin/piso
grep -q 'pisowifi/auth.sh' $A || { echo "Patakbuhin muna ang pisowifi-login.sh"; exit 1; }

# tamang oras (PH) para mag-reset ang benta tuwing hatinggabi
uci set system.@system[0].timezone='PST-8'; uci commit system; /etc/init.d/system reload 2>/dev/null

# remote: may sariling key, HOME, log at 3 server na salitan
cat > /usr/sbin/piso-remote <<'X'
#!/bin/sh
export HOME=/root; mkdir -p /root/.ssh
K=/etc/pisowifi/tunnel.key; L=/tmp/remote.log
[ -f $K ] || dropbearkey -t ed25519 -f $K >/dev/null 2>&1
i=$(cat /tmp/remote.n 2>/dev/null || echo 0); echo $((i + 1)) > /tmp/remote.n
case $((i % 3)) in 0) p=22; h=nokey@localhost.run; r=80 ;; 1) p=22; h=serveo.net; r=80 ;; *) p=443; h=free.pinggy.io; r=0 ;; esac
rm -f /tmp/remote.url; echo "$(date) sinusubukan: $h" > $L
sleep 1000000 | dbclient -y -y -T -K 30 -i $K -p $p -R $r:127.0.0.1:8081 $h 2>&1 | while read -r l; do
  [ $(wc -l < $L) -lt 60 ] && echo "$l" >> $L
  u=$(echo "$l" | grep -oE 'https://[A-Za-z0-9.-]+\.(lhr\.life|serveo\.net|serveousercontent\.com|pinggy\.link|pinggy-free\.link|pinggy\.io)' | grep -vE '//(dashboard|admin)\.' | head -1)
  [ -n "$u" ] && [ ! -f /tmp/remote.url ] || continue
  echo "$u/admin/" > /tmp/remote.url
  uclient-fetch -q -O /dev/null --post-data="PowerFi admin: $u/admin/" https://ntfy.sh/$(cat /etc/pisowifi/topic)
done
echo "$(date) naputol ang koneksyon" >> $L; rm -f /tmp/remote.url; sleep 20
X

# NodeMCU: walang key; unang NodeMCU sa sariling WiFi ang naka-bind
cat > /www/piso/cgi-bin/coin <<'X'
#!/bin/sh
. /etc/pisowifi/config
printf 'Content-Type: text/plain\r\n\r\n'
mac=$(awk -v ip="$REMOTE_ADDR" '$1==ip{print $4}' /proc/net/arp)
ssid=$(uci -q get wireless.nodemcu.ssid)
[ -n "$mac" ] && [ -n "$ssid" ] || exit
# dapat naka-connect sa NodeMCU WiFi mismo
ifn=$(iwinfo | awk -v s="\"$ssid\"" '$2=="ESSID:" && index($0,s){print $1}' | head -1)
[ -n "$ifn" ] && iwinfo $ifn assoclist | grep -qi "^$mac" || exit
exec 8>/tmp/piso-node.lock; flock 8
if [ -z "$NODE_MAC" ]; then
  sed -i "s/^NODE_MAC=.*/NODE_MAC=$mac/" /etc/pisowifi/config; NODE_MAC=$mac; logger -t powerfi "NodeMCU na-bind: $mac"
  if [ "$COIN_MODE" != nodemcu ]; then sed -i 's/^COIN_MODE=.*/COIN_MODE=nodemcu/' /etc/pisowifi/config; COIN_MODE=nodemcu; (/etc/init.d/pisowifi restart) >/dev/null 2>&1 8>&- & fi
fi
[ "$mac" = "$NODE_MAC" ] && [ "$COIN_MODE" = nodemcu ] || exit
n=$(echo "$QUERY_STRING" | sed -n 's/.*n=\([0-9]*\).*/\1/p'); id=$(echo "$QUERY_STRING" | sed -n 's/.*i=\([0-9]*\).*/\1/p')
ok=NO
if [ -n "$n" ] && [ -n "$id" ]; then
  ok=OK
  if [ "$id" != "$(cat /tmp/piso-node.id 2>/dev/null)" ]; then
    echo $id > /tmp/piso-node.id; i=0; while [ $i -lt $n ] && [ $i -lt 100 ]; do piso coin 8>&-; i=$((i+1)); done
  fi
fi
o=0; piso isopen 8>&- && o=1
echo "$o $ok ${NODE_COIN:-D6} ${NODE_SET:-D7} ${NODE_LEVEL:-high}"
X
if ! uci -q get wireless.nodemcu >/dev/null; then
  uci set wireless.nodemcu=wifi-iface
  for o in device=radio0 mode=ap network=lan encryption=psk2 hidden=1 ssid=PowerFi-Node key=powerfinode2026; do uci set wireless.nodemcu.$o; done
  uci commit wireless
fi

# auto delete ng sessions
[ -f /etc/pisowifi/clean ] || printf 'PERIOD=off\nSALES=0\n' > /etc/pisowifi/clean
cat > /usr/sbin/piso-clean <<'X'
#!/bin/sh
. /etc/pisowifi/clean
wipe() {
  for f in /tmp/piso/u/*; do [ -f $f ] && piso kick ${f##*/}; done
  rm -f /etc/pisowifi/exp/*
  [ $SALES = 1 ] && { cp /etc/pisowifi/sales.log /etc/pisowifi/sales.old; : > /etc/pisowifi/sales.log; }
  logger -t powerfi "nabura ang sessions (sales=$SALES)"
}
[ "$1" = now ] && { wipe; exit; }
case $PERIOD in week) k=$(date +%G-%V) ;; month) k=$(date +%Y-%m) ;; year) k=$(date +%Y) ;; *) exit ;; esac
[ $(date +%Y) -ge 2026 ] || exit
L=/etc/pisowifi/clean.last; old=$(cat $L 2>/dev/null)
[ "$old" = "$PERIOD $k" ] && exit
case "$old" in "$PERIOD "*) wipe ;; esac
echo "$PERIOD $k" > $L
X
grep -q piso-clean /etc/crontabs/root 2>/dev/null || { mkdir -p /etc/crontabs; echo '*/30 * * * * /usr/sbin/piso-clean' >> /etc/crontabs/root; /etc/init.d/cron enable; /etc/init.d/cron restart; }
chmod +x /usr/sbin/piso-remote /usr/sbin/piso-clean /www/piso/cgi-bin/coin

grep -q 'logger -t powerfi "coin' $S || sed -i 's/\(echo "$(date .*) $m $p coin" >> $LOG;\)/\1 logger -t powerfi "coin $m PHP$p";/; s/\(echo "$(date .*) $1 $4 voucher" >> $LOG\)/\1; logger -t powerfi "voucher $1 PHP$4"/' $S

cat > /tmp/case <<'X'
    unbind) go=wifi; sed -i 's/^NODE_MAC=.*/NODE_MAC=/' $P/config ;;
    clean) go=system; v=off; case "$(f per)" in week|month|year) v=$(f per) ;; esac; s=0; [ "$(f sl)" = 1 ] && s=1
      printf 'PERIOD=%s\nSALES=%s\n' $v $s > $P/clean; piso-clean ;;
    cleannow) go=system; piso-clean now ;;
    wan) go=wan; dec() { uhttpd -d "$(f $1 | tr '+' ' ')" | tr -d "\"'\\\\\$\`<>" | tr -d '\n'; }
      ip() { f $1 | tr -cd 0-9.; }
      p=$(f proto); ok=
      case $p in
        dhcp) ok=1 ;;
        static) [ -n "$(ip ip)" ] && [ -n "$(ip mask)" ] && [ -n "$(ip gw)" ] && case "$(ip ip)" in 10.0.0.*) ;; *) ok=1 ;; esac ;;
        pppoe) [ -n "$(dec user)" ] && ok=1 ;;
      esac
      if [ -n "$ok" ]; then
        for o in ipaddr netmask gateway dns username password; do uci -q delete network.wan.$o; done
        uci set network.wan.proto=$p
        if [ $p = static ]; then uci set network.wan.ipaddr=$(ip ip); uci set network.wan.netmask=$(ip mask); uci set network.wan.gateway=$(ip gw); d=$(ip dns); uci set network.wan.dns=${d:-8.8.8.8}; fi
        if [ $p = pppoe ]; then uci set network.wan.username="$(dec user)"; uci set network.wan.password="$(dec pass)"; fi
        uci commit network; logger -t powerfi "WAN: $p"; (sleep 2; /etc/init.d/network reload) >/dev/null 2>&1 &
      fi ;;
X
cat > /tmp/sec <<'X'
w() { uci -q get network.wan.$1 | tr -d "\"'<>&"; }
pr=$(w proto); o() { [ "$pr" = $1 ] && echo selected; }
echo "<section id=wan><div class=c><h3>WAN / Internet</h3><form method=post><input type=hidden name=a value=wan><p>Uri <select name=proto><option value=dhcp $(o dhcp)>DHCP (automatic)<option value=static $(o static)>Static IP<option value=pppoe $(o pppoe)>PPPoE</select></p><p><b>Static:</b> IP <input name=ip value='$(w ipaddr)'> Netmask <input name=mask value='$(w netmask)' placeholder=255.255.255.0> Gateway <input name=gw value='$(w gateway)'> DNS <input name=dns value='$(w dns)'></p><p><b>PPPoE:</b> Username <input name=user value='$(w username)'> Password <input type=password name=pass value='$(w password)'></p><button>I-apply</button></form><p>Kasalukuyang WAN IP: <b>$(ip -4 addr show wan 2>/dev/null | awk '/inet /{print $2}')$(ip -4 addr show pppoe-wan 2>/dev/null | awk '/inet /{print $2}')</b></p></div></section>"
echo '<section id=logs><div class=c><h3>System logs</h3><pre style="white-space:pre-wrap;font-size:12px;max-height:28em;overflow:auto">'
logread | grep -E 'powerfi|piso|hostapd.*(CONNECTED|DISCONNECTED)|dnsmasq-dhcp|netifd|pppd|dbclient' | tail -150 | sed 's/&/\&amp;/g; s/</\&lt;/g'
echo '</pre></div></section>'
X
ins() { awk 'NR==FNR{n=n $0 "\n"; next} !d && index($0,m){printf "%s", n; d=1} {print}' m="$2" $1 $A > /tmp/a.new && cp /tmp/a.new $A; }
grep -q '^    wan)' $A || ins /tmp/case '    pass) go=system'
grep -q 'id=logs' $A || ins /tmp/sec "echo '<section id=remote>"
# remote log at System > auto delete
cat > /tmp/rl <<'X'
echo "<pre style='white-space:pre-wrap;font-size:12px'>$(tail -15 /tmp/remote.log 2>/dev/null | sed 's/&/\&amp;/g; s/</\&lt;/g')</pre>"
X
grep -q 'tail -15 /tmp/remote.log' $A || ins /tmp/rl '. /etc/openwrt_release'
grep -q 'value=clean>' $A || sed -i 's|<section id=system><div class=c>|<section id=system><div class=c><h3>Auto delete sessions</h3><form method=post><input type=hidden name=a value=clean><select name=per><option value=off>Huwag<option value=week>Bawat linggo<option value=month>Bawat buwan<option value=year>Bawat taon</select> <label><input type=checkbox name=sl value=1> Pati sales records</label> <button>I-save</button></form><form method=post onsubmit="return confirm(\x27Burahin ang LAHAT ng sessions ngayon?\x27)"><input type=hidden name=a value=cleannow><button class=x>Burahin ang sessions ngayon</button></form></div><div class=c>|' $A
grep -q 'CLEAN-UI' $A || sed -i 's#^onhashchange=show;show();$#&\n/*CLEAN-UI*/fetch("/admin/clean.sh").then(r=>r.text()).then(t=>{const[p,s]=t.trim().split(" ");const f=document.querySelector("[name=per]");if(f){f.value=p;document.querySelector("[name=sl]").checked=s==="1"}});#' $A
cat > /www/piso/admin/clean.sh <<'X'
#!/bin/sh
. /usr/share/pisowifi/auth.sh
. /etc/pisowifi/clean
printf 'Content-Type: text/plain\r\n\r\n%s %s\n' $PERIOD $SALES
X
# menu sa kaliwa, alisin ang NodeMCU key
sed -i 's|<p>NodeMCU key: <code>$NODE_KEY</code></p>||
s|<p>MAC ng NodeMCU <input name=nm value=\\"$NODE_MAC\\" placeholder=aa:bb:cc:dd:ee:ff></p>|<p>Naka-bind na NodeMCU: <b>${NODE_MAC:-wala pa (kusang magbi-bind)}</b></p>|
s|Blangkong MAC = walang binding.</small>|</small><form method=post><input type=hidden name=a value=unbind><button class=x>I-unbind ang NodeMCU</button></form>|
/sed -i "s\/^NODE_MAC=\.\*\/NODE_MAC=$mc\/"/d
' $A
grep -q 'href="#wan"' $A || sed -i 's|<a href="#remote">Remote</a>|<a href="#wan">WAN</a><a href="#logs">Logs</a>&|' $A
grep -q 'SIDEBAR' $A || sed -i 's|</style>|/*SIDEBAR*/body{max-width:72em;display:grid;grid-template-columns:11em minmax(0,1fr);gap:0 1em;align-content:start;align-items:start}h2{grid-column:1/-1;grid-row:1}nav{grid-column:1;grid-row:2/span 30;flex-direction:column;position:sticky;top:.5em}section{grid-column:2;grid-row:2;margin-top:0;min-width:0}@media(max-width:600px){body{grid-template-columns:6.5em minmax(0,1fr);font-size:14px}}</style>|' $A
sed -i 's/PowerFi v1\.[0-9]/PowerFi v1.3/g' $A; echo 'PowerFi v1.3' > /etc/pisowifi/version
for f in /usr/sbin/piso-clean /etc/crontabs/root; do grep -qx $f /etc/sysupgrade.conf || echo $f >> /etc/sysupgrade.conf; done
/etc/init.d/piso-remote enabled 2>/dev/null && /etc/init.d/piso-remote restart
(sleep 3; wifi) >/dev/null 2>&1 &
echo 'Tapos na: PowerFi v1.3'

) || exit 1
(
#!/bin/sh
# PowerFi 1.4: Coinslot tab, top-right menu, English, AP on LAN ports
A=/www/piso/admin/index.sh; I=/www/piso/index.html; S=/usr/sbin/piso
grep -q 'id=logs' $A || { echo "Run pisowifi-v7.sh first"; exit 1; }
cat > /tmp/en.sed <<'X'
s|Ang active level ang signal kapag bukas ang slot\. Magkaiba dapat ang dalawang pin\.|Active level is the signal while the slot is open. The two pins must differ.|g
s|Nagfa-flash na\. Huwag patayin ang router nang 3 minuto\.|Flashing now. Do not power off the router for 3 minutes.|g
s|I-flash ito? Mabubura ang PowerFi at sales\.|Flash this file? PowerFi and sales will be erased.|g
s|Ibalik sa default OpenWrt? Mabubura lahat\.|Restore default OpenWrt? Everything will be erased.|g
s|Burahin ang LAHAT ng sessions ngayon?|Delete ALL sessions now?|g
s|Walang sagot mula sa router (code |No reply from router (code |g
s|Hulog barya, connected ka na|Drop a coin and get connected|g
s|wala pa (kusang magbi-bind)|none yet (binds automatically)|g
s|Burahin ang sessions ngayon|Delete sessions now|g
s|May gumagamit ng coin slot|Coin slot is in use|g
s|naka-off o kumokonekta pa|off or still connecting|g
s|Balik sa default OpenWrt|Restore default OpenWrt|g
s|Blangkong SSID = alisin\.|Blank SSID = remove.|g
s|NodeMCU WiFi at binding|NodeMCU WiFi and binding|g
s|(mabubura ang settings)|(erases all settings)|g
s|m:minuto h:oras d:araw|m:minutes h:hours d:days|g
s|Tinanggap ang voucher|Voucher accepted|g
s|Maghintay ng 1 minuto|Wait 1 minute|g
s|Hindi tamang firmware|Invalid firmware|g
s|I-unbind ang NodeMCU|Unbind NodeMCU|g
s|Naka-bind na NodeMCU|Bound NodeMCU|g
s|Gamitin ang voucher|Use voucher|g
s|Kasalukuyang WAN IP|Current WAN IP|g
s|Validity (0 = wala)|Validity (0 = none)|g
s|(0 = walang limit)|(0 = no limit)|g
s|Pati sales records|Include sales records|g
s|Maghulog ng barya|Insert your coins|g
s|Oras na nabili: |Time bought: |g
s|Valid hanggang: |Valid until: |g
s|mag-subscribe sa|subscribe to|g
s|Tumatakbong text|Scrolling text|g
s|Masyadong malaki|File too large|g
s|Coin at voucher|Coin vs voucher|g
s|I-save ang WiFi|Save WiFi|g
s|I-save ang pins|Save pins|g
s|Maling password|Wrong password|g
s|bagong password|new password|g
s|SSID (nakatago)|SSID (hidden)|g
s|(SSID) pangalan|(SSID) name|g
s|Wala pang benta|No sales yet|g
s|Kumokonekta\.\.\.|Connecting...|g
s|>Bawat linggo<|>Weekly<|g
s|Takbo ng benta|Sales trend|g
s|MAC ng NodeMCU|NodeMCU MAC|g
s|Kabuuang benta|Total sales|g
s|Mag-login muna|Please log in first|g
s|Mali ang code|Invalid code|g
s|+ Dagdag rate|+ Add rate|g
s|>Bawat buwan<|>Monthly<|g
s|2\.4G pangalan|2.4G name|g
s|>Bawat taon<|>Yearly<|g
s|Pinakamataas|Highest|g
s|Benta ngayon|Sales today|g
s|Walang oras|No time left|g
s|Ilan <input|Quantity <input|g
s|5G pangalan|5G name|g
s|\$b pangalan|$b name|g
s| oras \$((up| hr $((up|g
s|' segundo'|' seconds'|g
s|Oras (min)|Time (min)|g
s|Naka-pause|Paused|g
s|Tapos na<|Done<|g
s|>Burahin<|>Delete<|g
s|Edit oras|Edit time|g
s|>Gamitin<|>Apply<|g
s|>I-apply<|>Apply<|g
s|>Palitan<|>Change<|g
s|Na-upload|Uploaded|g
s|' oras '|' hr '|g
s|'linya '|'line '|g
s|>Aksyon<|>Action<|g
s|>I-save<|>Save<|g
s|>Minuto<|>Time<|g
s|Ang link|The link|g
s|>Isara<|>Close<|g
s|>Hulog |>Coin |g
s|(linya |(line |g
s|>Huwag<|>Never<|g
s|>Ilan <|>Quantity <|g
s|>I-off<|>Turn off<|g
s|Benta (|Sales (|g
s|>Petsa<|>Date<|g
s|>I-on<|>Turn on<|g
s|>Oras<|>Time<|g
s|>Uri <|>Type <|g
X
for f in $A /www/piso/admin/upload.sh $I /usr/share/pisowifi/auth.sh /www/piso/banner.svg; do [ -f $f ] && sed -i -f /tmp/en.sed $f; done

# sariling tab ang coinslot
sed -i 's|<section id=net><div class=c><h3>Coinslot</h3>|<section id=coin><div class=c><h3>Coinslot</h3>|
s|\(<section id=coin>.*</form></div>\)<div class=c>|\1</section><section id=net><div class=c>|
s#^\( *\(coinmode\|pins\|node\|unbind\))\) go=[a-z]*#\1 go=coin#' $A
grep -q 'href="#coin"' $A || sed -i 's|<a href="#net">Network</a>|<a href="#coin">Coinslot</a>&|' $A

# AP sa LAN port: makita ang mga client nito
if ! grep -q 'brctl showmacs' $S; then
  cat > /tmp/present <<'X'
present() {
  for i in $(iwinfo | awk '/ESSID/{print $1}'); do iwinfo $i assoclist; done | awk '/^[0-9A-F][0-9A-F]:/{print tolower($1)}'
  ports=$(for f in /sys/class/net/br-lan/brif/lan*/port_no; do printf '%d ' $(cat $f); done)
  brctl showmacs br-lan | awk -v P="$ports" 'BEGIN{split(P,a," ");for(i in a)w[a[i]]=1} w[$1] && $3=="no"{print tolower($2)}'
}
X
  awk 'NR==FNR{n=n $0 "\n"; next} /^present\(\)/{printf "%s", n; next} {print}' /tmp/present $S > /tmp/p.new && cp /tmp/p.new $S
fi

uci -q get wireless.nodemcu >/dev/null && { uci set wireless.nodemcu.hidden=1; uci commit wireless; (sleep 3; wifi) >/dev/null 2>&1 & }
sed -i 's/PowerFi v1\.[0-9]/PowerFi v1.4/g' $A; echo 'PowerFi v1.4' > /etc/pisowifi/version
echo 'Done: PowerFi v1.4'

) || exit 1
(
#!/bin/sh
# PowerFi 1.4.1: About at Logout bilang icons sa kanang itaas
A=/www/piso/admin/index.sh
grep -q 'id=logs' $A || { echo "Run pisowifi-v7.sh and v8 first"; exit 1; }
cp $A /root/admin.bak
# alisin ang dating script at ang About/Logout sa menu
cat > /tmp/js <<'X'
/*TOPBAR2*/(function(){var b=document.querySelectorAll('#wifi .c')[1],c=document.getElementById('coin');if(b&&c)c.appendChild(b)})();
X
cat > /tmp/top <<'X'
<div id="top"><a href="#about" title="About" aria-label="About"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7v.5"/></svg></a><a href="/admin/?logout" title="Logout" aria-label="Logout"><svg viewBox="0 0 24 24"><path d="M12 3v9M7 6.5a8 8 0 1 0 10 0"/></svg></a></div>
X
awk 'FILENAME=="/tmp/js"{js=$0; next} FILENAME=="/tmp/top"{top=$0; next}
 /TOPBAR/ || /^<div id="top">/ {next}
 /^<nav>/ {gsub(/<a href="#about">About<\/a>/,""); gsub(/<a href="\/admin\/\?logout">Logout<\/a>/,""); print top}
 /^onhashchange=show;show\(\);/ {print js}
 {print}' /tmp/js /tmp/top $A > /tmp/a.new && cp /tmp/a.new $A
# ayusin ang confirm na maaaring nasira ng lumang update
sed -i "s/confirm(x27\([^)]*\)x27)/confirm(\&#39;\1\&#39;)/g" $A
grep -q 'ICONS' $A || sed -i 's|</style>|/*ICONS*/#top{position:absolute;top:.7em;right:.7em;display:flex;gap:.5em}#top a{display:flex;align-items:center;justify-content:center;width:38px;height:38px;padding:0;background:#334155;border-radius:50%}#top svg{width:22px;height:22px;fill:none;stroke:#e2e8f0;stroke-width:2;stroke-linecap:round}h2{padding-right:6em}</style>|' $A
sed -i 's/PowerFi v1\.4\(\.1\)*/PowerFi v1.4.1/g' $A; echo 'PowerFi v1.4.1' > /etc/pisowifi/version
echo 'Done. Refresh the admin page.'

) || exit 1
(
#!/bin/sh
# PowerFi 1.4.2: bagong logo sa admin at default banner sa portal
A=/www/piso/admin/index.sh; I=/www/piso/index.html; AU=/usr/share/pisowifi/auth.sh
[ -f $A ] || { echo "PowerFi is not installed"; exit 1; }
img() { ucode -e "print(b64dec(trim(require('fs').readfile('/tmp/img.b64'))))" > $1; }
cat > /tmp/img.b64 <<'B'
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
B
img /www/piso/logo.jpg
cat > /tmp/img.b64 <<'B'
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
B
img /www/piso/banner.jpg
rm -f /tmp/img.b64
# logo kapalit ng text na "PowerFi Admin"
LOGO='<img src="/logo.jpg" alt="PowerFi Admin" style="display:block;width:180px;max-width:100%;background:#fff;border-radius:10px">'
sed -i "s|<h2>PowerFi Admin</h2>|<h2>$LOGO</h2>|" $A
[ -f $AU ] && sed -i "s|<h2>PowerFi Admin</h2>|<h2><img src=/logo.jpg alt=PowerFi style=width:260px;max-width:90%;background:#fff;border-radius:12px></h2>|" $AU
# default banner (itinatabi ang dating in-upload)
sed -i "s#this\.src='/banner\.svg'#this.src='/banner.jpg'#" $I
[ -f /www/piso/up/banner.jpg ] && mv /www/piso/up/banner.jpg /www/piso/up/banner.old
sed -i 's/PowerFi v1\.4\(\.[0-9]\)*/PowerFi v1.4.2/g' $A; echo 'PowerFi v1.4.2' > /etc/pisowifi/version
echo 'Done. Refresh the portal and admin page.'

) || exit 1
(
#!/bin/sh
# PowerFi 1.5: remote admin gamit ang ZeroTier (kapalit ng lumang tunnel)
A=/www/piso/admin/index.sh
grep -q 'id=logs' $A || { echo "Run the earlier updates first"; exit 1; }
# patayin ang lumang tunnel
[ -x /etc/init.d/piso-remote ] && { /etc/init.d/piso-remote stop; /etc/init.d/piso-remote disable; } >/dev/null 2>&1
command -v zerotier-cli >/dev/null || { apk update && apk add zerotier; }
command -v zerotier-cli >/dev/null || echo "WARNING: hindi na-install ang zerotier. Kailangan ng internet at bakanteng storage."
uci -q get firewall.pisozt >/dev/null || {
  uci set firewall.pisozt=zone
  for o in name=remote input=ACCEPT output=ACCEPT forward=REJECT; do uci set firewall.pisozt.$o; done
  uci add_list firewall.pisozt.device='zt+'; uci commit firewall; /etc/init.d/firewall restart >/dev/null 2>&1; }

cat > /tmp/case <<'X'
    zt) go=remote; id=$(f id | tr -cd a-f0-9)
      if command -v zerotier-cli >/dev/null; then
        if [ ${#id} = 16 ]; then
          uci set zerotier.global=zerotier; uci set zerotier.global.enabled=1
          uci set zerotier.piso=network; uci set zerotier.piso.id=$id; uci commit zerotier
          /etc/init.d/zerotier enable; /etc/init.d/zerotier restart >/dev/null 2>&1; sleep 3
        elif [ -z "$id" ]; then uci set zerotier.global.enabled=0; uci commit zerotier; /etc/init.d/zerotier stop >/dev/null 2>&1; fi
      fi ;;
X
cat > /tmp/sec <<'X'
echo '<section id=remote><div class=c><h3>Remote access (ZeroTier)</h3>'
if command -v zerotier-cli >/dev/null; then
  echo "<form method=post><input type=hidden name=a value=zt>Network ID <input name=id maxlength=16 size=18 value='$(uci -q get zerotier.piso.id | tr -cd a-f0-9)'> <button>Connect</button></form><p>Leave blank and press Connect to turn off.</p>"
  zi=$(zerotier-cli listnetworks 2>/dev/null | awk '$3!="<nwid>" && NF>=8 {print $NF}' | tr ',' '\n' | grep -E '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+/' | head -1 | cut -d/ -f1)
  if [ -n "$zi" ]; then echo "<p>Open from anywhere: <a href=http://$zi/admin/ style=color:#38bdf8>http://$zi/admin/</a></p>"
  else echo '<p>Not connected yet. Authorize this router on the ZeroTier website, then refresh.</p>'; fi
  echo "<pre style='white-space:pre-wrap;font-size:12px'>$(zerotier-cli info 2>&1 | tr -d '<>&'; zerotier-cli listnetworks 2>&1 | tr -d '<>&')</pre>"
else echo '<p>ZeroTier is not installed. Connect the router to the internet, then run: apk update &amp;&amp; apk add zerotier</p>'; fi
X
ins() { awk 'NR==FNR{n=n $0 "\n"; next} !d && index($0,m){printf "%s", n; d=1} {print}' m="$2" $1 $A > /tmp/a.new && cp /tmp/a.new $A; }
grep -q '^    zt)' $A || ins /tmp/case '    pass) go=system'
if ! grep -q 'value=zt>' $A; then
  ins /tmp/sec 'Link: <b>'
  sed -i '/Link: <b>/d; /ntfy app/d; /value=remote>/d; /tail -15 \/tmp\/remote.log/d' $A
fi
grep -qx /etc/config/zerotier /etc/sysupgrade.conf || echo /etc/config/zerotier >> /etc/sysupgrade.conf
sed -i 's/PowerFi v1\.[0-9]\(\.[0-9]\)*/PowerFi v1.5/g' $A; echo 'PowerFi v1.5' > /etc/pisowifi/version
echo 'Done: PowerFi v1.5. Admin > Remote'

) || exit 1
(
#!/bin/sh
# PowerFi 1.6: bagong captive portal (phone at PC)
I=/www/piso/index.html
[ -f $I ] || { echo "PowerFi is not installed"; exit 1; }
cp $I /root/index.html.bak
cat > /www/piso/cgi-bin/info <<'X'
#!/bin/sh
. /etc/pisowifi/config
printf 'Content-Type: application/json\r\nCache-Control: no-store\r\n\r\n'
mac=$(awk -v ip="$REMOTE_ADDR" '$1==ip{print $4}' /proc/net/arp)
nip=; [ -n "$NODE_MAC" ] && nip=$(awk -v m="$NODE_MAC" '$4==m && $3!="0x0"{print $1; exit}' /proc/net/arp)
printf '{"ip":"%s","mac":"%s","nmac":"%s","nip":"%s"}\n' "$REMOTE_ADDR" "$mac" "$NODE_MAC" "$nip"
X
chmod +x /www/piso/cgi-bin/info
cat > $I <<'X'
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><title>PowerFi</title>
<style>*{box-sizing:border-box}
body{margin:0;padding:10px;font-family:system-ui,sans-serif;font-size:16px;text-align:center;background:#0b1226;color:#fff;min-height:100vh}
#w{max-width:440px;margin:0 auto}
.card{background:rgba(127,127,127,.14);border:1px solid rgba(56,189,248,.55);border-radius:16px;padding:14px;margin-bottom:10px;box-shadow:0 4px 18px rgba(0,0,0,.25)}
img{display:block;width:100%;height:auto;border-radius:14px}
#mq{overflow:hidden;white-space:nowrap;font-size:1.25em;font-weight:bold;color:#facc15;margin:8px 0}#mq span{display:inline-block;padding-left:100%;animation:r 12s linear infinite}@keyframes r{to{transform:translateX(-100%)}}
#t{font-size:52px;font-size:clamp(40px,14vw,64px);font-weight:800;line-height:1.2;font-variant-numeric:tabular-nums}
#st,#nst{display:inline-block;border-radius:99px;padding:3px 12px;font-weight:bold;font-size:.9em;background:#475569;color:#fff}.on{background:#15803d!important}.off{background:#b91c1c!important}.hold{background:#b45309!important}
.lbl{font-size:.75em;opacity:.7;text-transform:uppercase;letter-spacing:.08em}#ex{font-weight:bold}#exl{color:#38bdf8;font-size:.9em}
button,input{font:inherit;width:100%;padding:14px;border-radius:12px;border:0;margin-top:8px}
button{background:#16a34a;color:#fff;font-weight:bold;cursor:pointer}button:active{transform:scale(.98)}#b{font-size:1.2em;background:linear-gradient(90deg,#16a34a,#22c55e)}#pz{background:#d97706}#rb{background:#2563eb}
input{background:#fff;color:#111;text-align:center;text-transform:uppercase;border:1px solid #94a3b8}
#msg{color:#facc15;min-height:1.2em;margin:6px 0 0}
table{width:100%;border-collapse:collapse;font-size:.9em}td,th{padding:6px 4px;border-bottom:1px solid rgba(127,127,127,.35);word-break:break-all}
#dv td:first-child{text-align:left;opacity:.7;white-space:nowrap;word-break:normal}#dv td:last-child{text-align:right;font-family:monospace}
.pop{position:fixed;top:0;right:0;bottom:0;left:0;background:rgba(0,0,0,.85);overflow:auto;padding:14px;display:none;z-index:9}.pop>div{background:#1e293b;color:#fff;border-radius:16px;padding:16px;max-width:400px;margin:24px auto}
@media(min-width:800px){body{padding:28px}#w{max-width:920px;display:flex;align-items:flex-start}#l,#r{flex:1;min-width:0}#l{margin-right:18px}#t{font-size:64px}}</style>
<link rel="stylesheet" href="/up/theme.css"></head><body>
<div id="w"><div id="l">
<img src="/up/banner.jpg" alt="PowerFi" onerror="this.onerror=null;this.src='/banner.jpg'">
<div id="mq"><span id="ti">PowerFi</span></div>
</div><div id="r">
<div class="card"><span id="st">Connecting...</span><div id="t">00:00:00</div><div class="lbl">Valid until</div><div id="ex">-</div><div id="exl"></div></div>
<div class="card"><button id="b">Insert coin</button><button id="pz" style="display:none">Pause time</button>
<input id="c" placeholder="Voucher code" maxlength="6" autocomplete="off"><button id="v">Use voucher</button><button id="rb">Rates</button><p id="msg"></p></div>
<div class="card"><table id="dv">
<tr><td>Your IP</td><td id="ip">-</td></tr><tr><td>Your MAC</td><td id="mac">-</td></tr>
<tr><td>Coinslot</td><td><span id="nst">...</span></td></tr><tr><td>NodeMCU IP</td><td id="nip">-</td></tr><tr><td>NodeMCU MAC</td><td id="nmac">-</td></tr></table></div>
</div></div>
<div class="pop" id="cm"><div><h2>Insert your coins</h2><p id="cw"></p><h1 id="cp"></h1><p id="ct"></p><table id="cl"></table><button id="done">Done</button></div></div>
<div class="pop" id="rm"><div><h2>Rates</h2><table id="rl"></table><button id="close">Close</button></div></div>
<audio id="sc" preload="auto"></audio><audio id="si" preload="auto" loop></audio>
<script>
var d={},tk='',drops=[],seen=0,at=0,busy=0;
function $(i){return document.getElementById(i)}
window.onerror=function(m,s,l){$('msg').innerHTML='Error: '+m+' (line '+l+')'};
try{tk=localStorage.getItem('tk')||''}catch(e){}
if(!/^[a-f0-9]{32}$/.test(tk)){tk='';while(tk.length<32)tk+=Math.floor(Math.random()*16).toString(16);try{localStorage.setItem('tk',tk)}catch(e){}}
function get(u,f){var x=new XMLHttpRequest();x.open('GET',u,true);x.timeout=8000;x.onreadystatechange=function(){if(x.readyState==4)f(x.status,x.responseText)};x.send()}
function call(a){
 get('/cgi-bin/api?'+a+'&t='+tk,function(s,r){
  var j;try{j=JSON.parse(r)}catch(e){}
  if(s!=200||!j||!j.rates){$('st').innerHTML='No reply from router (code '+s+')';return}
  d=j;show(a)})}
function two(n){return (n<10?'0':'')+n}
function rates(){return d.rates.split(' ').map(function(v){var x=v.split(':');return[+x[0],+x[1]]})}
function mins(n){var r=rates(),t=[0],i,k;for(i=1;i<=n;i++){t[i]=0;for(k=0;k<r.length;k++)if(r[k][0]<=i)t[i]=Math.max(t[i],t[i-r[k][0]]+r[k][1])}return t[n]}
function dur(n){var a=[];if(n>=1440)a.push(Math.floor(n/1440)+' day');if(n%1440>=60)a.push(Math.floor(n%1440/60)+' hr');if(n%60)a.push(n%60+' min');return a.join(' ')||'0 min'}
function play(a){try{var p=a.play();if(p&&p.catch)p.catch(function(){})}catch(e){}}
function show(a){
 var x=d.left,open=d.slot=='open',i,h='',sum=0;
 $('t').innerHTML=two(Math.floor(x/3600))+':'+two(Math.floor(x/60)%60)+':'+two(x%60);
 $('st').innerHTML=!x?'No time left':d.state=='run'?'&#9679; Connected':'&#10074;&#10074; Paused';
 $('st').className=!x?'off':d.state=='run'?'on':'hold';
 var s=d.exp&&x?Math.max(0,Math.floor(d.exp-new Date()/1000)):0;
 $('ex').innerHTML=!x?'-':d.exp?new Date(d.exp*1000).toLocaleString():'No expiry';
 $('exl').innerHTML=s?'Expires in '+(Math.floor(s/60)?dur(Math.floor(s/60)):'under 1 min'):'';
 if(d.slot=='busy')$('msg').innerHTML='Coin slot is in use';else if(a.indexOf('code=')==0)$('msg').innerHTML=d.err?'Invalid code':'Voucher accepted';else if(a!='status')$('msg').innerHTML='';
 $('pz').style.display=x?'':'none';$('pz').innerHTML=d.state=='run'?'Pause time':'Resume time';
 $('cm').style.display=open?'block':'none';
 if(!open){drops=[];seen=0;$('si').pause();return}
 if($('si').paused)play($('si'));
 if(d.pesos>seen){var n=d.pesos-seen;if(drops.length&&new Date()-at<2000)drops[drops.length-1]+=n;else drops.push(n);at=+new Date();seen=d.pesos;play($('sc'))}
 $('cw').innerHTML=d.wait+' seconds';$('cp').innerHTML='&#8369;'+d.pesos;$('ct').innerHTML='Time bought: '+dur(mins(d.pesos));
 for(i=0;i<drops.length;i++){var before=mins(sum);sum+=drops[i];h+='<tr><td>Coin '+(i+1)+'</td><td>&#8369;'+drops[i]+'</td><td>+'+dur(mins(sum)-before)+'</td></tr>'}
 $('cl').innerHTML=h}
$('b').onclick=function(){play($('si'));call('insert')};
$('done').onclick=function(){call('done')};
$('pz').onclick=function(){call(d.state=='run'?'pause':'resume')};
$('v').onclick=function(){call('code='+encodeURIComponent($('c').value.replace(/\s/g,'')))};
$('rb').onclick=function(){if(!d.rates)return;$('rl').innerHTML='<tr><th>Price</th><th>Time</th><th>Validity</th></tr>'+d.rates.split(' ').map(function(v){var x=v.split(':');return'<tr><td>&#8369;'+x[0]+'</td><td>'+dur(+x[1])+'</td><td>'+(+x[2]?dur(+x[2]):'No expiry')+'</td></tr>'}).join('');$('rm').style.display='block'};
$('close').onclick=function(){$('rm').style.display='none'};
function snd(id,n){get('/up/'+n+'.mp3',function(s){$(id).src=s==200?'/up/'+n+'.mp3':'/'+n+'.wav'})}
snd('sc','coin');snd('si','insert');
get('/up/title.txt',function(s,r){if(s==200){$('ti').textContent=r}});
function info(){get('/cgi-bin/info',function(s,r){var j;try{j=JSON.parse(r)}catch(e){return}
 ['ip','mac','nip','nmac'].forEach(function(k){$(k).textContent=j[k]||'-'});
 $('nst').textContent=j.nip?'Online':j.nmac?'Offline':'Not set up';$('nst').className=j.nip?'on':'off'})}
info();setInterval(info,10000);
call('status');setInterval(function(){call('status')},1500);
</script>
</body></html>
X
echo 'PowerFi v1.6' > /etc/pisowifi/version
sed -i 's/PowerFi v1\.[0-9]\(\.[0-9]\)*/PowerFi v1.6/g' /www/piso/admin/index.sh
echo 'Done: PowerFi v1.6'

) || exit 1
(
#!/bin/sh
# PowerFi 1.7: bagong itsura ng admin panel
A=/www/piso/admin/index.sh
grep -q 'id=logs' $A || { echo "Run the earlier updates first"; exit 1; }
cp $A /root/admin.bak
cat > /tmp/css <<'X'
<style>/*THEME2*/body{display:block;margin:0;max-width:none;padding:0 0 0 230px;background:#141517;color:#e8eaed;font:15px/1.45 system-ui,sans-serif;min-height:100vh}h2{position:fixed;left:0;top:0;width:230px;height:78px;margin:0;padding:14px 16px;box-sizing:border-box;background:#1e1f22;border-bottom:1px solid #34363b;z-index:3;display:flex;align-items:center}h2 img{max-height:50px;object-fit:contain}nav{position:fixed;left:0;top:78px;bottom:0;width:230px;box-sizing:border-box;padding:12px 10px;background:#1e1f22;border-right:1px solid #34363b;display:flex;flex-direction:column;flex-wrap:nowrap;gap:4px;overflow-y:auto;z-index:2}nav a{display:flex;align-items:center;gap:12px;flex:none;padding:11px 14px;border-radius:12px;background:none;color:#c4c7cc;font-weight:500}nav a:hover{background:#27292d}nav a.on{background:#1b2436;color:#8ab4f8}nav a::before{content:"";width:21px;height:21px;flex:none;background:currentColor;-webkit-mask:var(--i) center/contain no-repeat;mask:var(--i) center/contain no-repeat}section{margin:0;padding:66px 24px 30px;min-width:0;overflow:visible}section::before{display:block;font-size:1.6em;font-weight:700;margin:0 0 16px}.c,section .c{background:#1c1d20;border:1px solid #34363b;border-radius:16px;box-shadow:none;padding:18px;margin:0 0 16px;overflow-x:auto}.g{gap:14px;margin-bottom:16px}.g .c{margin:0}.c b.n{color:#8ab4f8;font-size:1.9em}h3{margin:0 0 14px;padding-bottom:12px;border-bottom:1px solid #34363b;font-size:1.1em}th{color:#8b9098;font-size:.75em;letter-spacing:.07em;text-transform:uppercase}td,th{padding:13px 10px;border-bottom:1px solid #34363b;text-align:left}tbody tr:hover td{background:#222428}input,select{background:#141517;color:#e8eaed;border:1px solid #3c3f45;border-radius:10px;padding:8px 10px}button{background:#2f6fed;border-radius:10px;padding:8px 14px;font-weight:600;cursor:pointer}button.x{background:#3a1f22;color:#f28b82;border:1px solid #6b2b30}.badge{display:inline-block;padding:3px 11px;border-radius:99px;font-size:.75em;font-weight:700;letter-spacing:.05em}.run{background:#14291d;color:#81e6a3}.pause{background:#2e2415;color:#f5b454}.frozen{background:#26282c;color:#aab0b8}.search{width:100%;max-width:340px;margin:0 0 8px!important;box-sizing:border-box}#top{position:fixed;top:14px;right:16px;z-index:4}@media(max-width:700px){body{padding-left:74px}h2{width:74px;padding:8px}h2 img{max-height:40px}nav{width:74px;padding:8px 5px}nav a{flex-direction:column;gap:3px;padding:8px 2px;font-size:10px}section{padding:66px 10px 20px}section::before{font-size:1.25em}td,th{padding:9px 6px}}nav a[href="#dash"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M4%204h7v9H4zM13%204h7v5h-7zM13%2011h7v9h-7zM4%2015h7v5H4z%27/%3E%3C/svg%3E")}nav a[href="#users"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M12%204a4%204%200%20110%208%204%204%200%20010-8zM4%2021c0-4%204-6%208-6s8%202%208%206%27/%3E%3C/svg%3E")}nav a[href="#vouchers"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M3%207h18v3a2%202%200%20000%204v3H3v-3a2%202%200%20000-4zM14%207v10%27/%3E%3C/svg%3E")}nav a[href="#rates"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M12%203a9%209%200%20110%2018%209%209%200%20010-18zM12%207v5l3%203%27/%3E%3C/svg%3E")}nav a[href="#wifi"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M2%209q10-9%2020%200M5%2013q7-6%2014%200M8.500%2016.500q3.500-3%207%200M12%2020h.01%27/%3E%3C/svg%3E")}nav a[href="#coin"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M12%203a9%209%200%20110%2018%209%209%200%20010-18zM9%2017V7h4a3%203%200%20010%206H9%27/%3E%3C/svg%3E")}nav a[href="#net"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M4%2013h16v7H4zM8%2017h.01M12%2013V7M8%206q4-4%208%200%27/%3E%3C/svg%3E")}nav a[href="#portal"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M3%205h18v14H3zM3%209h18%27/%3E%3C/svg%3E")}nav a[href="#wan"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M12%203a9%209%200%20110%2018%209%209%200%20010-18zM3%2012h18M12%203q-8%209%200%2018M12%203q8%209%200%2018%27/%3E%3C/svg%3E")}nav a[href="#logs"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M5%203h14v18H5zM8%208h8M8%2012h8M8%2016h5%27/%3E%3C/svg%3E")}nav a[href="#remote"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M7%207h10M7%2017h10M4%204h4v6H4zM16%2014h4v6h-4zM12%207v10%27/%3E%3C/svg%3E")}nav a[href="#system"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M12%209a3%203%200%20110%206%203%203%200%20010-6zM12%202v4M12%2018v4M2%2012h4M18%2012h4M5%205l3%203M16%2016l3%203M19%205l-3%203M8%2016l-3%203%27/%3E%3C/svg%3E")}#dash::before{content:"Dashboard"}#users::before{content:"Users and sessions"}#vouchers::before{content:"Vouchers"}#rates::before{content:"Rates"}#wifi::before{content:"WiFi"}#coin::before{content:"Coinslot"}#net::before{content:"Network"}#portal::before{content:"Captive portal"}#wan::before{content:"Internet (WAN)"}#logs::before{content:"System logs"}#remote::before{content:"Remote access"}#system::before{content:"System"}#about::before{content:"About"}</style>
X
cat > /tmp/js <<'X'
/*THEME2JS*/document.querySelectorAll('#users td,#users th').length&&document.querySelectorAll('#users td').forEach(function(t){var s=t.textContent;if(s=='run'||s=='pause'||s=='frozen')t.innerHTML='<span class="badge '+s+'">'+(s=='run'?'ONLINE':s=='pause'?'PAUSED':'FROZEN')+'</span>'});['users','vouchers'].forEach(function(id){var t=document.querySelector('#'+id+' table');if(!t)return;var i=document.createElement('input');i.className='search';i.placeholder='Search...';t.parentNode.insertBefore(i,t);i.oninput=function(){var q=i.value.toLowerCase();for(var n=1;n<t.rows.length;n++)t.rows[n].style.display=t.rows[n].textContent.toLowerCase().indexOf(q)<0?'none':''}});
X
grep -q 'THEME2\*' $A || { awk 'FILENAME=="/tmp/css"{c=$0; next} FILENAME=="/tmp/js"{j=$0; next} /^<nav>/{print c} /^onhashchange=show;show\(\);/{print j} {print}' /tmp/css /tmp/js $A > /tmp/a.new && cp /tmp/a.new $A; }
sed -i 's/PowerFi v1\.[0-9]\(\.[0-9]\)*/PowerFi v1.7/g' $A; echo 'PowerFi v1.7' > /etc/pisowifi/version
echo 'Done: PowerFi v1.7. Refresh the admin page.'

) || exit 1
(
#!/bin/sh
# PowerFi 1.8: grid na graphs may legend, live network, tanggal ang info box
A=/www/piso/admin/index.sh
grep -q 'THEME2' $A || { echo "Run pisowifi-v12.sh first"; exit 1; }
cat > /www/piso/admin/net.sh <<'X'
#!/bin/sh
. /usr/share/pisowifi/auth.sh
d=wan; [ -d /sys/class/net/pppoe-wan ] && d=pppoe-wan
printf 'Content-Type: text/plain\r\nCache-Control: no-store\r\n\r\n'
echo "$(cut -d' ' -f1 /proc/uptime) $(cat /sys/class/net/$d/statistics/rx_bytes) $(cat /sys/class/net/$d/statistics/tx_bytes)"
X
cat > /tmp/dash <<'X'
echo '</div><!--G13-->'
sd=$(awk '{d[$1]=1; if($5=="coin")c[$1]+=$4; else v[$1]+=$4} END{for(k in d) print k","c[k]+0","v[k]+0}' $P/sales.log | sort | tail -14 | tr '\n' ';')
cv=$(awk '{T+=$4; if($5=="coin")c+=$4} END{print c+0, T-c}' $P/sales.log); co=${cv% *}; vo=${cv#* }; pc=0; [ $((co + vo)) -gt 0 ] && pc=$((co * 100 / (co + vo)))
cat <<G
<style>.gg{display:grid;gap:14px;grid-template-columns:repeat(auto-fit,minmax(min(100%,300px),1fr));margin-top:14px}.gg .c{margin:0;min-width:0}.wide{grid-column:1/-1}.gg svg{display:block;width:100%;height:auto}.gg svg text{fill:#8b9098;font-size:11px}.lg{display:flex;flex-wrap:wrap;gap:16px;margin-top:8px;font-size:.85em}.lg i{display:inline-block;width:12px;height:12px;border-radius:3px;margin-right:6px}.pie{width:10em;height:10em;border-radius:50%;margin:auto;background:conic-gradient(#38bdf8 $pc%,#f59e0b 0)}</style>
<div class=gg>
<div class="c wide"><h3>Live network (internet)</h3><div id=live></div><div class=lg><span><i style=background:#38bdf8></i>Download <b id=ld>0</b> Mbps</span><span><i style=background:#a78bfa></i>Upload <b id=lu>0</b> Mbps</span></div></div>
<div class=c><h3>Sales per day (₱)</h3><div id=sales data-v="$sd"></div><div class=lg><span><i style=background:#38bdf8></i>Coin</span><span><i style=background:#f59e0b></i>Voucher</span></div></div>
<div class=c><h3>Coin vs voucher</h3><div class=pie></div><div class=lg><span><i style=background:#38bdf8></i>Coin ₱$co ($pc%)</span><span><i style=background:#f59e0b></i>Voucher ₱$vo</span></div></div>
</div>
G
cat <<'G'
<script>
(function(){
function chart(el,a,b,ca,cb,labels){
 var W=Math.max(260,el.clientWidth||600)-8,H=220,L=40,n=Math.max(a.length,2),m=Math.max.apply(null,a.concat(b,[1])),s='',i;
 m=m<5?Math.ceil(m):Math.ceil(m/4)*4;
 for(i=0;i<=4;i++){var y=10+i*45;s+='<line x1="'+L+'" x2="'+W+'" y1="'+y+'" y2="'+y+'" stroke="#34363b"/><text x="'+(L-6)+'" y="'+(y+4)+'" text-anchor="end">'+(+(m*(4-i)/4).toFixed(1))+'</text>'}
 var X=function(i){return L+i*(W-L-8)/(n-1)};
 for(i=0;i<n;i+=Math.ceil(n/Math.max(1,Math.floor(W/60))))s+='<line y1="10" y2="190" x1="'+X(i)+'" x2="'+X(i)+'" stroke="#2a2c30"/>'+(labels&&labels[i]?'<text x="'+X(i)+'" y="210" text-anchor="middle">'+labels[i]+'</text>':'');
 [[a,ca],[b,cb]].forEach(function(q){var p=q[0].map(function(v,i){return X(i)+','+(190-v*180/m)}).join(' ');s+='<polyline points="'+p+'" fill="none" stroke="'+q[1]+'" stroke-width="2.5"/>';if(labels)q[0].forEach(function(v,i){s+='<circle cx="'+X(i)+'" cy="'+(190-v*180/m)+'" r="3.5" fill="'+q[1]+'"/>'})});
 el.innerHTML='<svg viewBox="0 0 '+(W+8)+' 220">'+s+'</svg>';
}
var r=document.getElementById('sales').getAttribute('data-v').split(';').filter(Boolean).map(function(x){return x.split(',')});
chart(document.getElementById('sales'),r.map(function(x){return +x[1]}),r.map(function(x){return +x[2]}),'#38bdf8','#f59e0b',r.map(function(x){return x[0].slice(5)}));
var dn=[],up=[],last=null,i;for(i=0;i<60;i++){dn.push(0);up.push(0)}
var live=document.getElementById('live');chart(live,dn,up,'#38bdf8','#a78bfa');
function poll(){
 if(document.getElementById('dash').hidden||document.hidden){last=null;return}
 fetch('/admin/net.sh',{cache:'no-store'}).then(function(x){return x.text()}).then(function(t){
  var v=t.trim().split(' ').map(Number);if(v.length!=3||v.some(isNaN))return;
  if(last&&v[0]>last[0]){var s=v[0]-last[0],d=Math.max(0,v[1]-last[1])*8/1e6/s,u=Math.max(0,v[2]-last[2])*8/1e6/s;
   dn.push(d);dn.shift();up.push(u);up.shift();document.getElementById('ld').textContent=d.toFixed(2);document.getElementById('lu').textContent=u.toFixed(2);chart(live,dn,up,'#38bdf8','#a78bfa')}
  last=v}).catch(function(){});
}
poll();setInterval(poll,2000);
})();
</script>
G
X
if ! grep -q 'G13' $A; then
  cp $A /root/admin.bak
  awk 'NR==FNR{b=b $0 "\n"; next} /id=rn>/{next} !d && index($0,"<h3>Sales trend</h3>"){printf "%s", b; k=1; d=1; next} k{if(index($0,"<section id=users>")){k=0; sub(/<\/div>/,""); print} next} {print}' /tmp/dash $A > /tmp/a.new && cp /tmp/a.new $A
fi
sed -i 's/PowerFi v1\.[0-9]\(\.[0-9]\)*/PowerFi v1.8/g' $A; echo 'PowerFi v1.8' > /etc/pisowifi/version
echo 'Done: PowerFi v1.8. Refresh the admin page.'

) || exit 1
(
#!/bin/sh
# PowerFi 1.9: superlite, mabilis na coin count, isang record bawat device
S=/usr/sbin/piso; I=/www/piso/index.html; A=/www/piso/admin/index.sh; N=/www/piso/cgi-bin/coin
{ grep -q 'G13' $A && grep -q '^  coin)' $S; } || { echo "Run pisowifi-v13.sh first"; exit 1; }
cp $S /root/piso.bak; cp $I /root/index.html.bak

if ! grep -q '^addsale()' $S; then
cat > /tmp/add <<'X'
addsale() { # mac peso type : isang linya bawat device bawat araw
  awk -v d="$(date +%F)" -v t="$(date +%T)" -v m=$1 -v p=$2 -v k=$3 '$1==d && $3==m && $5==k {p+=$4; next} {print} END{print d, t, m, p, k}' $LOG > $LOG.tmp && mv $LOG.tmp $LOG
}
X
cat > /tmp/coin <<'X'
  coin) expire_slot; [ -f $D/slot ] || exit 0
    read m end p < $D/slot; get $m; q=$((p + ${2:-1}))
    add=$(( ($(minutes $q) - $(minutes $p)) * 60 ))
    put $m $((left + add)) run; valid $m $q
    echo "$m $(($(now) + SLOT_SECONDS)) $q" > $D/slot ;;
X
awk 'FILENAME=="/tmp/add"{a=a $0 "\n"; next} FILENAME=="/tmp/coin"{c=c $0 "\n"; next}
 /^close_slot\(\)/{printf "%s", a}
 /^  coin\)/{printf "%s", c; k=1; next}
 k{if(index($0,"> $D/slot ;;"))k=0; next} {print}' /tmp/add /tmp/coin $S > /tmp/p.new && cp /tmp/p.new $S
sed -i 's/echo "$(date .*) $m $p coin" >> $LOG;/addsale $m $p coin;/
s/echo "$(date .*) $1 $4 voucher" >> $LOG;/addsale $1 $4 voucher;/
s/m=${f##\*\/}; get $m$/m=${f##*\/}; get $m; o=$st/
s/^    put $m $left $st$/    if [ $st = $o ]; then echo "$left $st" > $U\/$m; else put $m $left $st; fi/' $S
fi

# bilangin muna ang sunod-sunod na pulse, saka isang tawag lang
cat > /usr/share/pisowifi/coin.uc <<'X'
import { open, stat, writefile } from 'fs';
let rx = open(`/sys/class/gpio/gpio${ARGV[0]}/value`, 'r');
let dir = `/sys/class/gpio/gpio${ARGV[1]}/direction`;
let openlv = int(ARGV[2]);
let stable = '1', prev = '1', cur = null, n = 0, count = 0, idle = 0;
for (;;) {
	rx.seek(0);
	let v = rx.read(1);
	if (v == prev && v != stable) {
		stable = v;
		if (v == '0') { count++; idle = 0; }
	}
	prev = v;
	if (count && ++idle >= 40) { system(`piso coin ${count} &`); count = 0; }
	if (n % 50 == 0) {
		let lv = stat('/tmp/piso/slot') ? openlv : 1 - openlv;
		if (lv != cur) { writefile(dir, lv ? 'high' : 'low'); cur = lv; }
	}
	n++;
	if (n % 1000 == 0) system('piso tick &');
	if (n % 60000 == 0) system('piso save &');
	sleep(5);
}
X

# NodeMCU: isang tawag, at iwinfo lang kapag may barya o wala pang binding
if [ -f $N ]; then
  sed -i 's/i=0; while \[ $i -lt $n \] .*; done$/[ $n -le 100 ] \&\& piso coin $n 8>\&-/
s/^\[ -n "$ifn" \] && iwinfo $ifn assoclist | grep -qi "^$mac" || exit$/case "$QUERY_STRING$NODE_MAC" in ""|*n=*) [ -n "$ifn" ] \&\& iwinfo $ifn assoclist | grep -qi "^$mac" || exit ;; *=*) ;; *) [ "$mac" = "$NODE_MAC" ] || exit ;; esac/' $N
fi

# portal: mabilis habang bukas ang slot, tipid kapag hindi; isang buod lang ng hulog
if ! grep -q 'LITE' $I; then
  sed -i "s#get('/cgi-bin/api?'+a+'&t='+tk,#get('/cgi-bin/api?'+a+(a!='status'||busy++%5==0?'\&t='+tk:''),#
/if(d.pesos>seen)/s/.*/ if(d.pesos>seen){seen=d.pesos;play(\$('sc'))}/
/for(i=0;i<drops.length;i++)/d
s/\$('cl').innerHTML=h}/}/
s/setInterval(info,10000)/setInterval(info,60000)/
s/call('status');setInterval(function(){call('status')},1500);/\/\/LITE\n(function loop(){call('status');setTimeout(loop,d.slot=='open'?400:3000)})();\nsetInterval(function(){if(d.left>0\&\&d.state=='run'\&\&d.slot!='open'){d.left--;var x=d.left;\$('t').innerHTML=two(Math.floor(x\/3600))+':'+two(Math.floor(x\/60)%60)+':'+two(x%60)}},1000);/" $I
fi

# Logs tab: isang record bawat device
if ! grep -q 'Coin records' $A; then
cat > /tmp/rec <<'X'
echo '<section id=logs><div class=c><h3>Coin records</h3><table><tr><th>Date</th><th>Last</th><th>Device</th><th>PHP</th><th>Type</th></tr>'
tail -60 $P/sales.log | sort -r | awk '{print "<tr><td>"$1"</td><td>"$2"</td><td>"$3"</td><td>"$4"</td><td>"$5"</td></tr>"}'
echo '</table></div>'
X
awk 'NR==FNR{r=r $0 "\n"; next} index($0,"<section id=logs><div class=c><h3>System logs"){printf "%s", r; sub(/<section id=logs>/,"")} {print}' /tmp/rec $A > /tmp/a.new && cp /tmp/a.new $A
fi
sed -i "s/grep -E 'powerfi|piso|[^']*'/grep -E 'powerfi|netifd|pppd'/; s/tail -150/tail -40/" $A

# patayin ang hindi kailangan (LuCI, IPv6 server, lumang tunnel)
for s in odhcpd rpcd; do [ -x /etc/init.d/$s ] && { /etc/init.d/$s stop; /etc/init.d/$s disable; } >/dev/null 2>&1; done
[ -x /etc/init.d/piso-remote ] && { /etc/init.d/piso-remote stop; /etc/init.d/piso-remote disable; } >/dev/null 2>&1
rm -f /usr/sbin/piso-remote /etc/init.d/piso-remote /tmp/remote.log
uci -q delete uhttpd.remote; uci -q delete uhttpd.main; uci commit uhttpd
uci set system.@system[0].log_size=32; uci commit system
if [ -z "$(uci -q get zerotier.piso.id)" ] && [ -x /etc/init.d/zerotier ]; then { /etc/init.d/zerotier stop; /etc/init.d/zerotier disable; } >/dev/null 2>&1; fi
[ $(awk '/MemTotal/{print $2}' /proc/meminfo) -lt 100000 ] && { apk update && apk add zram-swap; } >/dev/null 2>&1

sed -i 's/PowerFi v1\.[0-9]\(\.[0-9]\)*/PowerFi v1.9/g' $A; echo 'PowerFi v1.9' > /etc/pisowifi/version
/etc/init.d/uhttpd restart; /etc/init.d/pisowifi restart
echo 'Done: PowerFi v1.9'

) || exit 1
(
#!/bin/sh
# PowerFi 1.9.1: nagdadagdag ang validity bawat barya (kapareho ng oras)
S=/usr/sbin/piso
grep -q '^addsale()' $S || { echo "Run pisowifi-v14.sh first"; exit 1; }
cp $S /root/piso.bak2
if ! grep -q '^vmin()' $S; then
cat > /tmp/val <<'X'
vmin() { # peso -> "minuto validity" ng pinakamagandang kombinasyon ng rates
  awk -v n=$1 -v r="$RATES" 'BEGIN{c=split(r,a," ");for(i=1;i<=n;i++){b=0;w=0;for(j=1;j<=c;j++){split(a[j],x,":");if(x[1]<=i&&t[i-x[1]]+x[2]>b){b=t[i-x[1]]+x[2];w=v[i-x[1]]+x[3]}}t[i]=b;v[i]=w}print t[n]+0,v[n]+0}'
}
valid() { # mac minuto: idagdag sa expiry
  [ ${2:-0} -gt 0 ] || return 0; mkdir -p $P/exp
  n=$(date +%s); o=$(cat $P/exp/$1 2>/dev/null || echo 0); [ $o -lt $n ] && o=$n
  echo $((o + $2 * 60)) > $P/exp/$1
}
X
cat > /tmp/coin <<'X'
  coin) expire_slot; [ -f $D/slot ] || exit 0
    read m end p < $D/slot; get $m; q=$((p + ${2:-1}))
    set -- $(vmin $p) $(vmin $q)
    put $m $((left + ($3 - $1) * 60)) run; valid $m $(($4 - $2))
    echo "$m $(($(now) + SLOT_SECONDS)) $q" > $D/slot ;;
X
awk 'FILENAME=="/tmp/val"{a=a $0 "\n"; next} FILENAME=="/tmp/coin"{c=c $0 "\n"; next}
 /^valid\(\)/{printf "%s", a; k=2; next}
 k==2{if($0=="}")k=0; next}
 /^  coin\)/{printf "%s", c; k=1; next}
 k==1{if(index($0,"> $D/slot ;;"))k=0; next} {print}' /tmp/val /tmp/coin $S > /tmp/p.new && cp /tmp/p.new $S
sed -i 's/valid $1 $4;/valid $1 $(vmin $4 | cut -d" " -f2);/' $S
fi
echo 'PowerFi v1.9.1' > /etc/pisowifi/version; sed -i 's/PowerFi v1\.[0-9]\(\.[0-9]\)*/PowerFi v1.9.1/g' /www/piso/admin/index.sh
/etc/init.d/pisowifi restart
echo 'Done: PowerFi v1.9.1'

) || exit 1
(
#!/bin/sh
chmod +x /usr/sbin/piso /usr/sbin/pisod /usr/sbin/piso-net /usr/sbin/piso-clean /etc/init.d/pisowifi /www/piso/cgi-bin/* 2>/dev/null
# PowerFi license: 7-araw trial, tapos kailangan ng license key bawat router
S=/usr/sbin/piso; A=/www/piso/admin/index.sh; I=/www/piso/index.html
grep -q '^vmin()' $S || { echo "Run pisowifi-v15.sh first"; exit 1; }
mkdir -p /usr/share/pisowifi
cat > /usr/share/pisowifi/lic.sh <<'X'
SECRET=
TRIAL_DAYS=7
devid() { tr -d ':' < /sys/class/net/br-lan/address | tr a-f A-F; }
licchk() {
  P=/etc/pisowifi; D=/tmp/piso; mkdir -p $D; st=bad
  key=$(cat $P/license 2>/dev/null | tr -cd 'A-Za-z0-9-' | tr a-z A-Z); has=
  case $key in PF-????????-????????????????)
    e=${key#PF-}; e=${e%%-*}; h=$(echo ${key##*-} | tr A-Z a-z)
    if [ "$(printf '%s|%s|%s' $SECRET $(devid) $e | sha256sum | cut -c1-16)" = "$h" ]; then
      has=1; st=expired; { [ $(date +%Y%m%d) -le $e ] || [ $(date +%Y) -lt 2026 ]; } && st=ok
    fi ;; esac
  if [ -z "$has" ]; then
    [ -f $P/trial ] || { [ $(date +%Y) -ge 2026 ] && date +%s > $P/trial; }
    if [ -f $P/trial ]; then dl=$((TRIAL_DAYS - ($(date +%s) - $(cat $P/trial)) / 86400)); [ $dl -gt 0 ] && st=trial:$dl
    else st=trial:$TRIAL_DAYS; fi
  fi
  echo $st > $D/lic; cut -d. -f1 /proc/uptime > $D/licat
}
licok() { [ -f /tmp/piso/lic ] || licchk; case $(cat /tmp/piso/lic) in ok|trial*) return 0 ;; esac; return 1; }
X
if ! grep -q 'pisowifi/lic.sh' $S; then
  sed -i 's#^\. /etc/pisowifi/config$#&\n. /usr/share/pisowifi/lic.sh#' $S
  sed -i 's#^  insert) expire_slot$#  insert) licok || exit 5; expire_slot#
s#^  redeem) \# mac code$#  redeem) licok || exit 5#' $S
  sed -i 's#^  tick) tick ;;$#  tick) [ $(( $(now) - $(cat $D/licat 2>/dev/null || echo -9999) )) -gt 300 ] \&\& licchk; tick ;;\n  lic) licchk ;;#' $S
  sed -i 's/\\"rates\\":/\\"lic\\":\\"$(cat $D\/lic 2>\/dev\/null)\\",\\"rates\\":/' $S
fi
chmod 600 /usr/share/pisowifi/lic.sh

# admin: tab na License
if ! grep -q 'id=license' $A; then
cat > /tmp/case <<'X'
    lic) go=license; k=$(f k | tr -cd 'A-Za-z0-9-'); echo "$k" > $P/license; piso lic ;;
X
cat > /tmp/sec <<'X'
. /usr/share/pisowifi/lic.sh
ls=$(cat /tmp/piso/lic 2>/dev/null)
case $ls in ok) lt='<span class="badge run">LICENSED</span>' ;; trial*) lt="<span class='badge pause'>TRIAL: ${ls#trial:} day(s) left</span>" ;; expired) lt='<span class="badge frozen">LICENSE EXPIRED</span>' ;; *) lt='<span class="badge frozen">UNLICENSED</span>' ;; esac
echo "<section id=license><style>#license::before{content:'License'}nav a[href='#license']{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M15%207a4%204%200%2011-4%204M11%2011L3%2019M7%2015l2%202%27/%3E%3C/svg%3E")}</style><div class=c><h3>License</h3><p>Status: $lt</p><p>Device ID: <b style='font-family:monospace;user-select:all'>$(devid)</b></p><form method=post><input type=hidden name=a value=lic><p><input name=k style='width:100%;max-width:360px' placeholder='PF-XXXXXXXX-XXXXXXXXXXXXXXXX' value='$(cat $P/license 2>/dev/null | tr -cd 'A-Za-z0-9-')'></p><button>Activate</button></form><p style='opacity:.7'>Send the Device ID to the seller to get a license key. Without a license, selling stops after the trial. Existing customer time keeps running.</p></div></section>"
X
ins() { awk 'NR==FNR{n=n $0 "\n"; next} !d && index($0,m){printf "%s", n; d=1} {print}' m="$2" $1 $A > /tmp/a.new && cp /tmp/a.new $A; }
ins /tmp/case '    pass) go=system'
ins /tmp/sec "echo '<section id=remote>"
sed -i 's|<a href="#remote">Remote</a>|<a href="#license">License</a>&|' $A
fi

# portal: paalala at harang kapag walang license
if ! grep -q "L=='bad'" $I; then
  sed -i "s#^ if(!open){drops=\[\];seen=0;#var L=d.lic||'';\$('b').disabled=\$('v').disabled=(L=='bad'||L=='expired');if(L=='bad'||L=='expired')\$('msg').innerHTML='Unlicensed system. Please contact the owner.';else if(L.indexOf('trial')==0)\$('exl').innerHTML+=' | Trial: '+L.split(':')[1]+' day(s) left';\n&#" $I
fi
piso lic
sed -i 's/PowerFi v1\.[0-9]\(\.[0-9]\)*/PowerFi v2.0/g' $A; echo 'PowerFi v2.0' > /etc/pisowifi/version
echo "Done. Trial: $(cat /tmp/piso/lic). Device ID: $(. /usr/share/pisowifi/lic.sh; devid)"

) || exit 1
(
#!/bin/sh
# PowerFi license 2.1: 3-araw trial, Device ID mula sa flash (factory partition), revoke at transfer, Buy License screen
chmod +x /usr/sbin/piso /usr/sbin/pisod /usr/sbin/piso-net /usr/sbin/piso-clean /etc/init.d/pisowifi /www/piso/cgi-bin/* 2>/dev/null
L=/usr/share/pisowifi/lic.sh; A=/www/piso/admin/index.sh; I=/www/piso/index.html
grep -q '^licchk' $L 2>/dev/null || { echo "Run pisowifi-license.sh first"; exit 1; }
# I-EDIT ANG MGA ITO BAGO PATAKBUHIN: BUY_TEXT, BUY_URL (link ng Messenger/FB), REVOKE_URL (link ng listahan ng na-revoke)
cat > /tmp/lic.new <<'X'
SECRET=
TRIAL_DAYS=3
BUY_TEXT="Contact the seller to buy a license."
BUY_URL=""
REVOKE_URL=""
devid() {
  [ -s /tmp/piso/devid ] && { cat /tmp/piso/devid; return; }
  dev=$FACTORY_DEV
  if [ -z "$dev" ]; then for m in /sys/class/mtd/mtd[0-9] /sys/class/mtd/mtd[0-9][0-9]; do [ "$(cat $m/name 2>/dev/null)" = factory ] && { dev=/dev/mtd${m##*mtd}ro; break; }; done; fi
  if [ -r "$dev" ]; then id=$(dd if=$dev bs=1024 count=64 2>/dev/null | sha256sum | cut -c1-12)
  else id=$(tr -d ':' < /sys/class/net/br-lan/address | sha256sum | cut -c1-12); fi
  id=$(echo $id | tr a-f A-F); mkdir -p /tmp/piso; echo $id > /tmp/piso/devid; echo $id
}
revfetch() {
  n=$(cut -d. -f1 /proc/uptime); l=$(cat $D/revat 2>/dev/null || echo -99999)
  { [ $((n - l)) -gt 21600 ] || [ $n -lt $l ]; } || return 0
  echo $n > $D/revat
  uclient-fetch -q -T 8 -O $D/rev.tmp "$REVOKE_URL" >/dev/null 2>&1 && [ -f $D/rev.tmp ] && tr -d '\r' < $D/rev.tmp > $P/revoked
}
licchk() {
  P=/etc/pisowifi; D=/tmp/piso; mkdir -p $D; st=bad; id=$(devid)
  key=$(cat $P/license 2>/dev/null | tr -cd 'A-Za-z0-9-' | tr a-z A-Z); has=
  [ -n "$REVOKE_URL" ] && ( revfetch ) 9>&- &
  case $key in PF-????????-????????????????)
    e=${key#PF-}; e=${e%%-*}; h=$(echo ${key##*-} | tr A-Z a-z)
    if [ "$(printf '%s|%s|%s' $SECRET $id $e | sha256sum | cut -c1-16)" = "$h" ]; then
      has=1; st=expired; { [ $(date +%Y%m%d) -le $e ] || [ $(date +%Y) -lt 2026 ]; } && st=ok
    fi ;; esac
  if [ -z "$has" ]; then
    [ -f $P/trial ] || { [ $(date +%Y) -ge 2026 ] && date +%s > $P/trial; }
    if [ -f $P/trial ]; then dl=$((TRIAL_DAYS - ($(date +%s) - $(cat $P/trial)) / 86400)); [ $dl -gt 0 ] && st=trial:$dl
    else st=trial:$TRIAL_DAYS; fi
  fi
  if [ -s $P/revoked ]; then
    grep -qixF "$id" $P/revoked && st=revoked
    [ -n "$key" ] && grep -qixF "$key" $P/revoked && st=revoked
  fi
  echo $st > $D/lic; cut -d. -f1 /proc/uptime > $D/licat
}
licok() { [ -f /tmp/piso/lic ] || licchk; case $(cat /tmp/piso/lic) in ok|trial*) return 0 ;; esac; return 1; }
X
chmod 600 /tmp/lic.new; cp /tmp/lic.new $L; rm -f /tmp/piso/devid
cat > /www/piso/cgi-bin/info <<'X'
#!/bin/sh
. /etc/pisowifi/config; . /usr/share/pisowifi/lic.sh
printf 'Content-Type: application/json\r\nCache-Control: no-store\r\n\r\n'
mac=$(awk -v ip="$REMOTE_ADDR" '$1==ip{print $4}' /proc/net/arp)
nip=; [ -n "$NODE_MAC" ] && nip=$(awk -v m="$NODE_MAC" '$4==m && $3!="0x0"{print $1; exit}' /proc/net/arp)
printf '{"ip":"%s","mac":"%s","nmac":"%s","nip":"%s","dev":"%s","buy":"%s","burl":"%s"}\n' "$REMOTE_ADDR" "$mac" "$NODE_MAC" "$nip" "$(devid)" "$(echo $BUY_TEXT | tr -d '"\\')" "$BUY_URL"
X
chmod +x /www/piso/cgi-bin/info
sed -i "s/L=='expired')/L=='expired'||L=='revoked')/g" $I
if ! grep -q 'id="lk"' $I; then
cat > /tmp/lk <<'X'
<div id="lk" style="display:none;position:fixed;top:0;right:0;bottom:0;left:0;background:#0b1226;z-index:20;overflow:auto;padding:20px;text-align:center"><div class="card" style="max-width:420px;margin:30px auto"><h1>&#9888; License required</h1><p id="lkm"></p><p>Device ID<br><b id="lkd" style="font-family:monospace;font-size:1.3em;user-select:all"></b></p><p id="lkt"></p><a id="lku" style="display:none" target="_blank"><button>Buy license</button></a></div></div>
X
  awk 'NR==FNR{b=b $0 "\n"; next} /^<audio id="sc"/{printf "%s", b} {print}' /tmp/lk $I > /tmp/i.new && cp /tmp/i.new $I
  sed -i "s#^var L=d.lic||'';#&\$('lk').style.display=(L=='bad'||L=='expired'||L=='revoked')?'block':'none';\$('lkm').textContent=L=='revoked'?'This license has been revoked.':'Your trial or license has expired. Buy a license to continue.';#" $I
  sed -i "s#\['ip','mac','nip','nmac'\].forEach(function(k){\$(k).textContent=j\[k\]||'-'});#&\$('lkd').textContent=j.dev||'';\$('lkt').textContent=j.buy||'';if(j.burl){\$('lku').href=j.burl;\$('lku').style.display='inline'}#" $I
fi
sed -i "s#expired) lt=#revoked) lt='<span class=\"badge frozen\">LICENSE REVOKED</span>' ;; expired) lt=#" $A
sed -i 's/PowerFi v[0-9.]*/PowerFi v2.1/g' $A; echo 'PowerFi v2.1' > /etc/pisowifi/version
piso lic
echo "Done. Device ID: $(. $L; devid)  Status: $(cat /tmp/piso/lic)"

) || exit 1
(
#!/bin/sh
# PowerFi 2.2: naka-lock ang NodeMCU WiFi/binding, at OTA update mula sa admin
chmod +x /usr/sbin/piso /usr/sbin/pisod /usr/sbin/piso-net /usr/sbin/piso-clean /etc/init.d/pisowifi /www/piso/cgi-bin/* 2>/dev/null
A=/www/piso/admin/index.sh; P=/etc/pisowifi
[ -f /usr/share/pisowifi/lic.sh ] || { echo "Run the license scripts first"; exit 1; }
OTA_URL=""   # I-EDIT: folder ng update server, halimbawa https://raw.githubusercontent.com/USER/REPO/main
cp $A /root/admin.bak3

# 1) I-lock ang NodeMCU WiFi at binding
touch $P/nodelock
if ! grep -q 'nodelock' $A; then
  sed -i '/^ *a=$(f a)/a [ -f $P/nodelock ] \&\& case "$a" in node) a=skip ;; esac' $A
  sed -i '/name=ns value=/{s/<input name=ns /<input disabled name=ns /; s/<input name=nk /<input type=password disabled name=nk /; s/<button>Save<\/button><\/form>/<button disabled>Save<\/button><\/form>/; s/Blank SSID = remove\./Locked: SSID and password can no longer be edited./; }' $A
  sed -i 's#/\*ICONS\*/#&input:disabled,button:disabled{opacity:.45;cursor:not-allowed}#' $A
fi

# gawing active ulit ang Unbind kahit naka-install na ang naunang bersyon
sed -i 's/<button class=x disabled>Unbind NodeMCU/<button class=x>Unbind NodeMCU/; s/case "$a" in node|unbind) a=skip/case "$a" in node) a=skip/' $A

# 2) OTA update
mkdir -p /usr/share/pisowifi
[ -f /usr/share/pisowifi/ota.conf ] || echo 'OTA_URL=""' > /usr/share/pisowifi/ota.conf
[ -n "$OTA_URL" ] && echo "OTA_URL=\"$OTA_URL\"" > /usr/share/pisowifi/ota.conf
cat > /www/piso/admin/ota.sh <<'X'
#!/bin/sh
. /usr/share/pisowifi/auth.sh
. /usr/share/pisowifi/lic.sh
. /usr/share/pisowifi/ota.conf
printf 'Content-Type: text/plain\r\nCache-Control: no-store\r\n\r\n'
cur=$(sed 's/^PowerFi v//' /etc/pisowifi/version)
mf() {
  [ -n "$OTA_URL" ] || { echo "ERR|Update server is not configured"; return 1; }
  rm -f /tmp/ota.mf; uclient-fetch -q -T 10 -O /tmp/ota.mf "$OTA_URL/latest.txt" >/dev/null 2>&1; [ -s /tmp/ota.mf ] || { echo "ERR|Cannot reach the update server"; return 1; }
  set -- $(head -1 /tmp/ota.mf | tr -d '\r'); ver=$1; sha=$2; sig=$3; file=$4
  case "$ver$file" in ""|*[!A-Za-z0-9._-]*) echo "ERR|Invalid update file"; return 1 ;; esac
  [ "$(printf '%s|%s|%s|%s' $SECRET $ver $sha $file | sha256sum | cut -c1-16)" = "$sig" ] || { echo "ERR|Update signature is invalid"; return 1; }
}
case "$QUERY_STRING" in
  version) echo "v$cur" ;;
  check) mf || exit; if [ "$ver" = "$cur" ]; then echo "OK|You are up to date (v$cur)"; else echo "NEW $ver|Update available: v$ver (installed: v$cur)"; fi ;;
  install)
    [ "$REQUEST_METHOD" = POST ] || exit
    case "$HTTP_REFERER" in "http://$HTTP_HOST/"*|"https://$HTTP_HOST/"*) ;; *) exit ;; esac
    mf || exit
    rm -f /tmp/ota.pkg; uclient-fetch -q -T 90 -O /tmp/ota.pkg "$OTA_URL/$file" >/dev/null 2>&1
    [ "$(sha256sum /tmp/ota.pkg 2>/dev/null | cut -d' ' -f1)" = "$sha" ] || { echo "ERR|Download failed or checksum mismatch"; rm -f /tmp/ota.pkg; exit; }
    echo "Installing v$ver ..." > /tmp/ota.log
    S=setsid; command -v setsid >/dev/null || S=
    $S sh -c 'sh /tmp/ota.pkg >> /tmp/ota.log 2>&1; echo "PowerFi v'$ver'" > /etc/pisowifi/version; echo "EXIT $?" >> /tmp/ota.log' </dev/null >/dev/null 2>&1 9>&- &
    echo "Installing v$ver ..." ;;
  url) echo "$OTA_URL" ;;
  seturl)
    [ "$REQUEST_METHOD" = POST ] || exit
    case "$HTTP_REFERER" in "http://$HTTP_HOST/"*|"https://$HTTP_HOST/"*) ;; *) exit ;; esac
    u=$(head -c 300 | sed -n 's/^u=//p'); u=$(awk -v s="$u" 'BEGIN{h="0123456789abcdef";o="";while(i=match(s,/%[0-9A-Fa-f][0-9A-Fa-f]/)){o=o substr(s,1,i-1) sprintf("%c",(index(h,tolower(substr(s,i+1,1)))-1)*16+index(h,tolower(substr(s,i+2,1)))-1);s=substr(s,i+3)}print o s}'); u=${u%/}
    case "$u" in ""|*[!A-Za-z0-9./_:~%+-]*) [ -z "$u" ] && echo 'OTA_URL=""' > /usr/share/pisowifi/ota.conf && echo "OK|Update URL cleared" || echo "ERR|Invalid URL" ;;
      http://*|https://*) echo "OTA_URL=\"$u\"" > /usr/share/pisowifi/ota.conf; echo "OK|Saved" ;;
      *) echo "ERR|URL must start with http:// or https://" ;; esac ;;
  log) cat /tmp/ota.log 2>/dev/null ;;
esac
X
chmod +x /www/piso/admin/ota.sh
sed -i 's#\*upload\.sh)#*upload.sh|*ota.sh|*net.sh|*clean.sh)#' /usr/share/pisowifi/auth.sh
if ! grep -q 'otaCheck' $A; then
cat > /tmp/ui <<'X'
<h3>Software update</h3><p>Installed: <b id=ov>...</b> <span id=oa></span></p><p><input id=ou placeholder="Update URL (https://raw.githubusercontent.com/USER/REPO/main)" style="width:100%;max-width:440px"> <button type=button onclick="otaSave()">Save URL</button></p><button type=button onclick="otaCheck()">Check for updates</button> <button type=button id=oi onclick="otaInstall()" style="display:none">Install update</button><pre id=ol style="white-space:pre-wrap;font-size:12px"></pre>
<script>
function otaSave(){fetch('/admin/ota.sh?seturl',{method:'POST',body:'u='+encodeURIComponent(ou.value.trim())}).then(function(r){return r.text()}).then(function(t){ol.textContent=t.split('|')[1]||t})}
function otaCheck(){ol.textContent='Checking...';fetch('/admin/ota.sh?check',{cache:'no-store'}).then(function(r){return r.text()}).then(function(t){t=t.trim();var p=t.split('|');ol.textContent=p[1]||t;oi.style.display=t.indexOf('NEW')==0?'inline':'none'})}
function otaInstall(){if(!confirm('Install the update now? The admin page may be unavailable for about a minute.'))return;fetch('/admin/ota.sh?install',{method:'POST'}).then(function(r){return r.text()}).then(function(t){ol.textContent=t;if(t.indexOf('ERR')==0)return;var n=0,h=setInterval(function(){fetch('/admin/ota.sh?log',{cache:'no-store'}).then(function(r){return r.text()}).then(function(l){ol.textContent=l;if(/EXIT \d+/.test(l)||++n>100){clearInterval(h);setTimeout(function(){location.reload()},1500)}}).catch(function(){})},3000)})}
fetch('/admin/ota.sh?url').then(function(r){return r.text()}).then(function(t){ou.value=t.trim()});
fetch('/admin/ota.sh?version').then(function(r){return r.text()}).then(function(t){ov.textContent=t.trim()});
</script>
</div><div class=c>
X
awk 'NR==FNR{u=u $0 "\n"; next} !d && index($0,"</div><div class=c><h3>Firmware upgrade"){i=index($0,"</div><div class=c><h3>Firmware upgrade"); printf "%s%s%s\n", substr($0,1,i-1), "</div><div class=c>" u, substr($0,i+length("</div><div class=c>")); d=1; next} {print}' /tmp/ui $A > /tmp/a.new && cp /tmp/a.new $A
fi
if ! grep -q 'otaSave' $A; then
  sed -i 's#<p>Installed: <b id=ov>#<p><input id=ou placeholder="Update URL (https://raw.githubusercontent.com/USER/REPO/main)" style="width:100%;max-width:440px"> <button type=button onclick="otaSave()">Save URL</button></p>&#' $A
  sed -i "s#^function otaCheck(){#function otaSave(){fetch('/admin/ota.sh?seturl',{method:'POST',body:'u='+encodeURIComponent(ou.value.trim())}).then(function(r){return r.text()}).then(function(t){ol.textContent=t.split('|')[1]||t})}\\n&#; s#^fetch('/admin/ota.sh?version')#fetch('/admin/ota.sh?url').then(function(r){return r.text()}).then(function(t){ou.value=t.trim()});\\n&#" $A
fi
echo 'PowerFi v2.3' > $P/version; sed -i 's/PowerFi v[0-9.]*/PowerFi v2.3/g' $A
echo 'Done: PowerFi v2.3'

) || exit 1
(
#!/bin/sh
# PowerFi 2.4: auto OTA (walang URL field), proteksyon laban sa clone ng Device ID
chmod +x /usr/sbin/piso /usr/sbin/pisod /usr/sbin/piso-net /usr/sbin/piso-clean /etc/init.d/pisowifi /www/piso/cgi-bin/* /www/piso/admin/ota.sh 2>/dev/null
OTA_URL="https://raw.githubusercontent.com/zztrasher101zz/powerfi-updates/main"
L=/usr/share/pisowifi/lic.sh; A=/www/piso/admin/index.sh; O=/www/piso/admin/ota.sh; P=/etc/pisowifi
[ -f $L ] && [ -f $O ] || { echo "Run the license and OTA updates first"; exit 1; }
[ -n "$OTA_URL" ] && echo "OTA_URL=\"$OTA_URL\"" > /usr/share/pisowifi/ota.conf

# --- lic.sh: bagong bahagi (ang SECRET at mga setting sa itaas ay hindi ginagalaw)
cat > /tmp/lic.tail <<'X'
devid() {
  [ -s /tmp/piso/devid ] && { cat /tmp/piso/devid; return; }
  dev=$FACTORY_DEV
  if [ -z "$dev" ]; then for m in /sys/class/mtd/mtd[0-9] /sys/class/mtd/mtd[0-9][0-9]; do [ "$(cat $m/name 2>/dev/null)" = factory ] && { dev=/dev/mtd${m##*mtd}ro; break; }; done; fi
  if [ -r "$dev" ]; then id=$( { dd if=$dev bs=1024 count=64 2>/dev/null; cat /etc/pisowifi/idsalt 2>/dev/null; } | sha256sum | cut -c1-12)
  else id=$( { tr -d ':' < /sys/class/net/br-lan/address; cat /etc/pisowifi/idsalt 2>/dev/null; } | sha256sum | cut -c1-12); fi
  id=$(echo $id | tr a-f A-F); mkdir -p /tmp/piso; echo $id > /tmp/piso/devid; echo $id
}
otabase() { . /usr/share/pisowifi/ota.conf 2>/dev/null; echo "$OTA_URL"; }
revfetch() {
  url=$REVOKE_URL; [ -n "$url" ] || { b=$(otabase); [ -n "$b" ] && url=$b/revoked.txt; }
  [ -n "$url" ] || return 0
  n=$(cut -d. -f1 /proc/uptime); l=$(cat $D/revat 2>/dev/null || echo -99999)
  { [ $((n - l)) -gt 21600 ] || [ $n -lt $l ]; } || return 0
  echo $n > $D/revat
  uclient-fetch -q -T 8 -O $D/rev.tmp "$url" >/dev/null 2>&1 && [ -f $D/rev.tmp ] && tr -d '\r' < $D/rev.tmp > $P/revoked
}
hb() { # heartbeat: kapag may ibang router na may parehong Device ID, gagawa ng bagong ID
  [ $(date +%Y) -ge 2026 ] || return 0
  n=$(cut -d. -f1 /proc/uptime); l=$(cat $D/hbat 2>/dev/null || echo -99999)
  { [ $((n - l)) -gt 1800 ] || [ $n -lt $l ]; } || return 0
  echo $n > $D/hbat
  topic=pf-$(printf '%s|hb' $SECRET | sha256sum | cut -c1-20)
  [ -f $D/bootid ] || tr -dc a-f0-9 </dev/urandom | head -c8 > $D/bootid
  b=$(cat $D/bootid); t=$(date +%s); me=$(devid)
  sig=$(printf '%s|%s|%s|%s' $SECRET $me $b $t | sha256sum | cut -c1-16)
  uclient-fetch -q -T 8 -O /dev/null --post-data="$me $b $t $sig" "https://ntfy.sh/$topic" >/dev/null 2>&1
  uclient-fetch -q -T 8 -O $D/hb.in "https://ntfy.sh/$topic/raw?poll=1&since=12h" >/dev/null 2>&1 || return 0
  bt=$(( $(date +%s) - n ))
  while read -r i2 b2 t2 s2; do
    [ "$i2" = "$me" ] && [ "$b2" != "$b" ] || continue
    [ "$(printf '%s|%s|%s|%s' $SECRET $i2 $b2 $t2 | sha256sum | cut -c1-16)" = "$s2" ] || continue
    [ "$t2" -gt $((bt + 120)) ] 2>/dev/null || continue
    tr -dc a-f0-9 </dev/urandom | head -c8 > $P/idsalt; date +%F > $P/clone.flag
    rm -f /tmp/piso/devid $D/lic $D/licat; logger -t powerfi "duplicate Device ID detected, new ID generated"; return 0
  done < $D/hb.in
}
licchk() {
  P=/etc/pisowifi; D=/tmp/piso; mkdir -p $D; st=bad; id=$(devid)
  key=$(cat $P/license 2>/dev/null | tr -cd 'A-Za-z0-9-' | tr a-z A-Z); has=
  ( revfetch; hb ) 9>&- &
  case $key in PF-????????-????????????????)
    e=${key#PF-}; e=${e%%-*}; h=$(echo ${key##*-} | tr A-Z a-z)
    if [ "$(printf '%s|%s|%s' $SECRET $id $e | sha256sum | cut -c1-16)" = "$h" ]; then
      has=1; st=expired; { [ $(date +%Y%m%d) -le $e ] || [ $(date +%Y) -lt 2026 ]; } && st=ok
    fi ;; esac
  if [ -z "$has" ]; then
    [ -f $P/trial ] || { [ $(date +%Y) -ge 2026 ] && date +%s > $P/trial; }
    if [ -f $P/trial ]; then dl=$((TRIAL_DAYS - ($(date +%s) - $(cat $P/trial)) / 86400)); [ $dl -gt 0 ] && st=trial:$dl
    else st=trial:$TRIAL_DAYS; fi
  fi
  if [ -s $P/revoked ]; then
    grep -qixF "$id" $P/revoked && st=revoked
    [ -n "$key" ] && grep -qixF "$key" $P/revoked && st=revoked
  fi
  echo $st > $D/lic; cut -d. -f1 /proc/uptime > $D/licat
}
licok() { [ -f /tmp/piso/lic ] || licchk; case $(cat /tmp/piso/lic) in ok|trial*) return 0 ;; esac; return 1; }
X
awk '/^devid\(\)/{exit} {print}' $L > /tmp/lic.head; cat /tmp/lic.head /tmp/lic.tail > /tmp/lic.new; chmod 600 /tmp/lic.new; cp /tmp/lic.new $L; rm -f /tmp/piso/devid

# --- License tab: babala kapag may duplicate
grep -q 'clone.flag' $A || { sed -i 's#^echo "<section id=license>#cw=; [ -f /etc/pisowifi/clone.flag ] \&\& cw="<p><span class=\\"badge frozen\\">DUPLICATE ID DETECTED</span> A new Device ID was generated. Contact the seller for a new license.</p>"\n&#; s#<h3>License</h3>#<h3>License</h3>$cw#' $A; }

# --- OTA: kusang tingin, walang URL field
grep -q '  avail)' $O || sed -i 's#^  log) cat /tmp/ota.log 2>/dev/null ;;#  avail) n=$(cut -d. -f1 /proc/uptime); l=$(cat /tmp/ota.chk 2>/dev/null || echo -99999)\n    if [ $((n - l)) -gt 21600 ] || [ $n -lt $l ]; then echo $n > /tmp/ota.chk; if mf >/dev/null 2>\&1; then echo "$ver" > /tmp/ota.avail; else rm -f /tmp/ota.avail; fi; fi\n    [ -s /tmp/ota.avail ] \&\& [ "$(cat /tmp/ota.avail)" != "$cur" ] \&\& cat /tmp/ota.avail ;;\n&#' $O
if ! grep -q "ota.sh?avail" $A; then
  cat > /tmp/banner <<'X'
fetch('/admin/ota.sh?avail',{cache:'no-store'}).then(function(r){return r.text()}).then(function(t){t=t.trim();if(!/^[0-9][0-9.]*$/.test(t))return;oa.textContent='New: v'+t;oi.style.display='inline';var b=document.createElement('div');b.className='c';b.style.cssText='border-color:#8ab4f8;margin:0 0 14px';b.innerHTML='<b>Update available: v'+t+'</b> &nbsp; <button type="button" onclick="otaInstall()">Install now</button>';var s=document.querySelector('section');s.parentNode.insertBefore(b,s)});
X
  awk 'NR==FNR{b=b $0 "\n"; next} !d && index($0,"fetch(\x27/admin/ota.sh?version\x27)"){printf "%s", b; d=1} {print}' /tmp/banner $A > /tmp/a.new && cp /tmp/a.new $A
  sed -i "s#ou.value=t.trim()}#ou.value=t.trim();if(t.trim())ou.parentNode.style.display='none'}#" $A
fi
echo 'PowerFi v2.4' > $P/version; sed -i 's/PowerFi v[0-9.]*/PowerFi v2.4/g' $A
piso lic 2>/dev/null
echo "Done: PowerFi v2.4. Device ID: $(. $L; devid)"

) || exit 1
(
#!/bin/sh
# PowerFi 2.5: anti-brownout, watchdog at bagong firmware upgrade
chmod +x /usr/sbin/piso /usr/sbin/pisod /usr/sbin/piso-net /usr/sbin/piso-clean /etc/init.d/pisowifi /www/piso/cgi-bin/* 2>/dev/null
S=/usr/sbin/piso; A=/www/piso/admin/index.sh; P=/etc/pisowifi
[ -f $S ] && [ -f $A ] || { echo "PowerFi is not installed"; exit 1; }

# 1) mas kaunting sulat sa flash: isulat lang kapag may nagbago, kada 10 minuto, at may sync
awk '/^save\(\)/{print "save() { for f in $U/*; do [ -f $f ] && echo \"${f##*/} $(cat $f)\"; done > $P/users.tmp; if cmp -s $P/users.tmp $P/users 2>/dev/null; then rm -f $P/users.tmp; else sync; mv $P/users.tmp $P/users; sync; fi; }"; next} {print}' $S > /tmp/p.new && cp /tmp/p.new $S
sed -i 's/n % 60000 == 0/n % 120000 == 0/' /usr/share/pisowifi/coin.uc
sed -i 's/-lt 100 \]; do piso tick/-lt 200 ]; do piso tick/' /usr/sbin/pisod

# 2) bantay: ibabangon ang mga serbisyong namatay, at magre-reboot kung tuloy-tuloy ang problema
cat > /usr/sbin/piso-watch <<'X'
#!/bin/sh
P=/etc/pisowifi; D=/tmp/piso; mkdir -p $D
# ayusin ang config kung nasira o kulang (halimbawa pagkatapos ng brownout)
touch $P/config
add() { grep -q "^$1=" $P/config || echo "$1=$2" >> $P/config; }
add RATES '"1:5:0 5:30:0 10:75:0 20:180:0"'; add SLOT_SECONDS 30; add COIN_GPIO 2; add SLOT_GPIO 1; add OPEN_LEVEL 0; add AUTOFREEZE 1
add COIN_MODE uart; add NODE_KEY "$(tr -dc a-f0-9 </dev/urandom | head -c16)"; add NODE_COIN D6; add NODE_SET D7; add NODE_LEVEL high; add NODE_MAC ''
[ -s $P/opts ] || printf 'DOWN=0\nUP=0\nSHARE=0\n' > $P/opts
bad=0; up=$(cut -d. -f1 /proc/uptime)
[ $up -gt 180 ] || exit 0
ps w | grep -q '[p]isod\|[c]oin\.uc' || { logger -t powerfi-watch "pisod stopped, restarting"; /etc/init.d/pisowifi restart; bad=$((bad+1)); }
nft list table inet piso >/dev/null 2>&1 || { logger -t powerfi-watch "firewall table missing, restarting"; /etc/init.d/pisowifi restart; bad=$((bad+1)); }
netstat -ln 2>/dev/null | grep -q ':80 ' || { logger -t powerfi-watch "web server down, restarting"; /etc/init.d/uhttpd restart; bad=$((bad+1)); }
pidof dnsmasq >/dev/null || { logger -t powerfi-watch "dnsmasq down, restarting"; /etc/init.d/dnsmasq restart; bad=$((bad+1)); }
if iwinfo 2>/dev/null | grep -q ESSID; then rm -f $D/wifibad; else
  w=$(( $(cat $D/wifibad 2>/dev/null || echo 0) + 1 )); echo $w > $D/wifibad
  [ $w -ge 3 ] && { logger -t powerfi-watch "no WiFi, reloading"; wifi reload; echo 0 > $D/wifibad; bad=$((bad+1)); }
fi
free=$(awk '/MemAvailable/{print $2}' /proc/meminfo)
if [ ${free:-99999} -lt 6000 ]; then logger -t powerfi-watch "low memory ${free}KB"; sync; echo 3 > /proc/sys/vm/drop_caches; /etc/init.d/uhttpd restart; bad=$((bad+1)); fi
if [ $bad -gt 0 ]; then c=$(( $(cat $D/wdbad 2>/dev/null || echo 0) + 1 )); else c=0; fi; echo $c > $D/wdbad
[ $c -ge 6 ] && [ $up -gt 900 ] && { logger -t powerfi-watch "repeated failures, rebooting"; sync; reboot; }
exit 0
X
chmod +x /usr/sbin/piso-watch
grep -q piso-watch /etc/crontabs/root 2>/dev/null || { mkdir -p /etc/crontabs; echo '* * * * * /usr/sbin/piso-watch' >> /etc/crontabs/root; }
/etc/init.d/cron enable >/dev/null 2>&1; /etc/init.d/cron restart >/dev/null 2>&1
grep -q 'system watchdog' /etc/init.d/pisowifi || sed -i 's/^\( *\)piso-net$/\1piso-net\n\1ubus call system watchdog "{\\"frequency\\":5,\\"timeout\\":30}" >\/dev\/null 2>\&1/' /etc/init.d/pisowifi
grep -qx /usr/sbin/piso-watch /etc/sysupgrade.conf || echo /usr/sbin/piso-watch >> /etc/sysupgrade.conf

# 3) firmware upgrade na may pag-verify, log, at pagpili ng keep/erase settings
cat > /www/piso/admin/fw.sh <<'X'
#!/bin/sh
. /usr/share/pisowifi/auth.sh
printf 'Content-Type: text/plain\r\nCache-Control: no-store\r\n\r\n'
F=/tmp/fw.bin
okref() { [ "$REQUEST_METHOD" = POST ] && case "$HTTP_REFERER" in "http://$HTTP_HOST/"*|"https://$HTTP_HOST/"*) return 0 ;; esac; return 1; }
case "$QUERY_STRING" in
  up)
    okref || exit
    n=${CONTENT_LENGTH:-0}
    { [ "$n" -gt 1048576 ] && [ "$n" -le 33554432 ]; } 2>/dev/null || { echo "ERR|Invalid file size ($n bytes)"; exit; }
    rm -f $F /tmp/fw.ok /tmp/fw.log
    free=$(awk '/MemAvailable/{print $2}' /proc/meminfo)
    [ $((free * 1024)) -gt $((n + 25000000)) ] || { echo "ERR|Not enough free memory ($((free / 1024)) MB) for this file"; exit; }
    head -c $n > $F; got=$(wc -c < $F)
    [ "$got" = "$n" ] || { echo "ERR|Upload incomplete ($got of $n bytes). Try again."; rm -f $F; exit; }
    msg=$(sysupgrade -T $F 2>&1) || { echo "ERR|Not accepted: $(echo $msg | tr -d '<>&|')"; rm -f $F; exit; }
    sha=$(sha256sum $F | cut -d' ' -f1); echo $sha > /tmp/fw.ok
    echo "OK|accepted|$n|$sha" ;;
  flash*)
    okref || exit
    [ -f /tmp/fw.ok ] && [ -f $F ] || { echo "ERR|Upload and verify a file first"; exit; }
    [ "$(sha256sum $F | cut -d' ' -f1)" = "$(cat /tmp/fw.ok)" ] || { echo "ERR|The file changed, upload again"; exit; }
    opt=; case "$QUERY_STRING" in *keep=0*) opt=-n ;; esac
    sync; S=setsid; command -v setsid >/dev/null || S=
    : > /tmp/fw.log
    $S sh -c "sleep 3; echo 'Starting sysupgrade $opt' >> /tmp/fw.log; sysupgrade -v $opt $F >> /tmp/fw.log 2>&1; echo \"sysupgrade exit \$?\" >> /tmp/fw.log" </dev/null >/dev/null 2>&1 &
    echo "OK|Flashing started" ;;
  log) cat /tmp/fw.log 2>/dev/null ;;
esac
X
chmod +x /www/piso/admin/fw.sh
sed -i 's#\*upload\.sh|\*ota\.sh#*upload.sh|*fw.sh|*ota.sh#' /usr/share/pisowifi/auth.sh
if ! grep -q 'fwVerify' $A; then
cat > /tmp/fwui <<'X'
<h3>Firmware upgrade</h3><p>Choose the sysupgrade .bin file for your router, then press Upload and verify.</p><input type=file id=fwf accept=".bin"> <button type=button onclick="fwVerify()">Upload and verify</button>
<p id=fwi></p><label><input type=checkbox id=fwk checked> Keep settings (recommended)</label><br><button type=button class=x id=fwb style="display:none" onclick="fwFlash()">Flash now</button><pre id=fwl style="white-space:pre-wrap;font-size:12px"></pre>
<script>
function fwVerify(){var f=fwf.files[0];if(!f){fwl.textContent='Choose a file first';return}fwb.style.display='none';fwi.textContent='';
 var x=new XMLHttpRequest();x.open('POST','/admin/fw.sh?up');x.upload.onprogress=function(e){if(e.lengthComputable)fwl.textContent='Uploading '+Math.round(e.loaded*100/e.total)+'%'};
 x.onload=function(){var p=x.responseText.trim().split('|');if(p[0]=='OK'){fwl.textContent='Verified by the router.';fwi.textContent=Math.round(p[2]/1048576*10)/10+' MB, sha256 '+p[3];fwb.style.display='inline'}else fwl.textContent=p[1]||x.responseText};
 x.onerror=function(){fwl.textContent='Upload failed. Check the connection and try again.'};x.send(f)}
function fwFlash(){if(!confirm(fwk.checked?'Flash this firmware and keep your settings?':'Flash this firmware and ERASE all settings and sales?'))return;
 fetch('/admin/fw.sh?flash&keep='+(fwk.checked?1:0),{method:'POST'}).then(function(r){return r.text()}).then(function(t){var p=t.trim().split('|');fwl.textContent=p[1]||t;if(p[0]!='OK')return;fwb.style.display='none';
 var n=0,h=setInterval(function(){fetch('/admin/fw.sh?log',{cache:'no-store'}).then(function(r){return r.text()}).then(function(l){if(l.trim())fwl.textContent=l;n=0}).catch(function(){fwl.textContent+='\nThe router is flashing and restarting. Wait about 4 minutes, then reconnect and refresh.';if(++n>2)clearInterval(h)})},4000)})}
</script>
X
awk 'NR==FNR{u=u $0 "\n"; next} index($0,"<h3>Firmware upgrade</h3>") && !d {i=index($0,"<h3>Firmware upgrade</h3>"); j=index(substr($0,i),"</p>"); printf "%s%s%s\n", substr($0,1,i-1), u, substr($0,i+j+3); d=1; next} {print}' /tmp/fwui $A > /tmp/a.new && cp /tmp/a.new $A
fi
uci set uhttpd.piso.script_timeout=300; uci set uhttpd.piso.network_timeout=300; uci commit uhttpd; /etc/init.d/uhttpd reload >/dev/null 2>&1
echo 'PowerFi v2.5' > $P/version; sed -i 's/PowerFi v[0-9.]*/PowerFi v2.5/g' $A
echo 'Done: PowerFi v2.5'

) || exit 1
(
#!/bin/sh
# PowerFi 2.6: portal na kasya sa screen, mas matibay ang mga button
I=/www/piso/index.html
[ -f $I ] || { echo "PowerFi is not installed"; exit 1; }
cp $I /root/index.html.bak6
cat > $I <<'X'
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><title>PowerFi</title>
<style>*{box-sizing:border-box}
html,body{margin:0;min-height:100%}
body{padding:8px;font-family:system-ui,sans-serif;font-size:15px;text-align:center;background:#0b1226;color:#fff;min-height:100vh;display:flex;justify-content:center;align-items:center}
#w{width:100%;max-width:440px}
.card{background:rgba(127,127,127,.14);border:1px solid rgba(56,189,248,.55);border-radius:14px;padding:8px 10px;margin-bottom:7px}
#bn{display:block;width:100%;height:19vh;min-height:70px;max-height:230px;object-fit:cover;border-radius:12px}
#mq{overflow:hidden;white-space:nowrap;font-size:1.1em;font-weight:bold;color:#facc15;margin:5px 0}#mq span{display:inline-block;padding-left:100%;animation:r 12s linear infinite}@keyframes r{to{transform:translateX(-100%)}}
#st,#nst{display:inline-block;border-radius:99px;padding:1px 10px;font-weight:bold;font-size:.8em;background:#475569;color:#fff}.on{background:#15803d!important}.off{background:#b91c1c!important}.hold{background:#b45309!important}
#t{font-size:34px;font-size:clamp(30px,8.5vh,58px);font-weight:800;line-height:1.1;margin:2px 0;font-variant-numeric:tabular-nums}
#exl{color:#38bdf8}.sm{font-size:.78em;opacity:.85}
button,input{font:inherit;width:100%;padding:11px 8px;border-radius:11px;border:0;margin:0;min-height:42px}
button{background:#16a34a;color:#fff;font-weight:bold;cursor:pointer;touch-action:manipulation}button:active{transform:scale(.98)}button:disabled{opacity:.4}
#b{font-size:1.15em;background:linear-gradient(90deg,#16a34a,#22c55e)}#pz{background:#d97706}#rb{background:#2563eb}#v{background:#7c3aed}
input{background:#fff;color:#111;text-align:center;text-transform:uppercase}
.row{display:flex;gap:7px;margin-top:7px}.row>*{flex:1;min-width:0}.row>input{flex:1.5}
#msg{color:#facc15;min-height:1.1em;margin:5px 0 0;font-size:.85em}
.dv{display:grid;grid-template-columns:1fr 1fr;gap:1px 8px;font-size:11px;text-align:left}.dv b{opacity:.65;font-weight:normal}.dv span{font-family:monospace}.full{grid-column:1/-1}
table{width:100%;border-collapse:collapse;font-size:.9em}td,th{padding:6px 4px;border-bottom:1px solid rgba(127,127,127,.35)}
.pop{position:fixed;top:0;right:0;bottom:0;left:0;background:rgba(0,0,0,.88);overflow:auto;padding:14px;display:none;z-index:9}.pop>div{background:#1e293b;color:#fff;border-radius:16px;padding:16px;max-width:400px;margin:20px auto}
#lk{background:#0b1226;z-index:20}
@media(min-width:700px){body{padding:24px}#w{max-width:900px;display:flex;align-items:flex-start;gap:16px}#l,#r{flex:1;min-width:0}#bn{height:34vh}#t{font-size:clamp(34px,9vh,64px)}.dv{font-size:12px}}</style>
<link rel="stylesheet" href="/up/theme.css"></head><body>
<div id="w"><div id="l">
<img id="bn" src="/up/banner.jpg" alt="PowerFi" onerror="this.onerror=null;this.src='/banner.jpg'">
<div id="mq"><span id="ti">PowerFi</span></div>
<div class="card dv"><div><b>IP </b><span id="ip">-</span></div><div><b>MAC </b><span id="mac">-</span></div>
<div><b>Coinslot </b><span id="nst">...</span></div><div><b>NodeMCU </b><span id="nip">-</span></div><div class="full"><b>NodeMCU MAC </b><span id="nmac">-</span></div></div>
</div><div id="r">
<div class="card"><span id="st">Connecting...</span><div id="t">00:00:00</div><div class="sm">Valid until: <b id="ex">-</b></div><div class="sm" id="exl"></div></div>
<div class="card"><button id="b">Insert coin</button>
<div class="row"><button id="pz" style="display:none">Pause time</button><button id="rb">Rates</button></div>
<div class="row"><input id="c" placeholder="Voucher code" maxlength="6" autocomplete="off"><button id="v">Use voucher</button></div>
<p id="msg"></p></div>
</div></div>
<div class="pop" id="cm"><div><h2>Insert your coins</h2><p id="cw"></p><h1 id="cp"></h1><p id="ct"></p><button id="done">Done</button></div></div>
<div class="pop" id="rm"><div><h2>Rates</h2><table id="rl"></table><button id="close" style="margin-top:10px">Close</button></div></div>
<div class="pop" id="lk"><div><h1>&#9888; License required</h1><p id="lkm"></p><p>Device ID<br><b id="lkd" style="font-family:monospace;font-size:1.3em;user-select:all"></b></p><p id="lkt"></p><a id="lku" style="display:none" target="_blank"><button>Buy license</button></a></div></div>
<audio id="sc" preload="auto"></audio><audio id="si" preload="auto" loop></audio>
<script>
var d={},tk='',seen=0,busy=0,fails=0;
function $(i){return document.getElementById(i)}
window.onerror=function(m,s,l){$('msg').innerHTML='Error: '+m+' (line '+l+')'};
try{tk=localStorage.getItem('tk')||''}catch(e){}
if(!/^[a-f0-9]{32}$/.test(tk)){tk='';while(tk.length<32)tk+=Math.floor(Math.random()*16).toString(16);try{localStorage.setItem('tk',tk)}catch(e){}}
function get(u,f){var x=new XMLHttpRequest();x.open('GET',u,true);x.timeout=8000;x.onreadystatechange=function(){if(x.readyState==4)f(x.status,x.responseText)};x.send()}
function call(a){
 get('/cgi-bin/api?'+a+(a!='status'||busy++%5==0?'&t='+tk:''),function(s,r){
  var j;try{j=JSON.parse(r)}catch(e){}
  if(s!=200||!j||!j.rates){fails++;$('st').className='off';$('st').innerHTML=s==0?'No connection to router':'Router error ('+s+')';if(fails>1)$('msg').innerHTML='Reconnect to the WiFi and refresh.';return}
  fails=0;d=j;show(a)})}
function two(n){return (n<10?'0':'')+n}
function clock(x){$('t').innerHTML=two(Math.floor(x/3600))+':'+two(Math.floor(x/60)%60)+':'+two(x%60)}
function rates(){return d.rates.split(' ').map(function(v){var x=v.split(':');return[+x[0],+x[1]]})}
function mins(n){var r=rates(),t=[0],i,k;for(i=1;i<=n;i++){t[i]=0;for(k=0;k<r.length;k++)if(r[k][0]<=i)t[i]=Math.max(t[i],t[i-r[k][0]]+r[k][1])}return t[n]}
function dur(n){var a=[];if(n>=1440)a.push(Math.floor(n/1440)+' day');if(n%1440>=60)a.push(Math.floor(n%1440/60)+' hr');if(n%60)a.push(n%60+' min');return a.join(' ')||'0 min'}
function play(a){try{var p=a.play();if(p&&p.catch)p.catch(function(){})}catch(e){}}
function show(a){
 var x=d.left,open=d.slot=='open',L=d.lic||'',unl=(L=='bad'||L=='expired'||L=='revoked');
 clock(x);
 $('st').innerHTML=!x?'No time left':d.state=='run'?'&#9679; Connected':'&#10074;&#10074; Paused';
 $('st').className=!x?'off':d.state=='run'?'on':'hold';
 var s=d.exp&&x?Math.max(0,Math.floor(d.exp-new Date()/1000)):0;
 $('ex').innerHTML=!x?'-':d.exp?new Date(d.exp*1000).toLocaleString():'No expiry';
 $('exl').innerHTML=s?'Expires in '+(Math.floor(s/60)?dur(Math.floor(s/60)):'under 1 min'):'';
 if(L.indexOf('trial')==0)$('exl').innerHTML+=(s?' | ':'')+'Trial: '+L.split(':')[1]+' day(s) left';
 $('b').disabled=$('v').disabled=unl;
 $('lk').style.display=unl?'block':'none';$('lkm').textContent=L=='revoked'?'This license has been revoked.':'Your trial or license has expired. Buy a license to continue.';
 if(unl)$('msg').innerHTML='Unlicensed system. Please contact the owner.';
 else if(d.slot=='busy')$('msg').innerHTML='Coin slot is in use';
 else if(a.indexOf('code=')==0)$('msg').innerHTML=d.err?'Invalid code':'Voucher accepted';
 else if(a!='status')$('msg').innerHTML='';
 $('pz').style.display=x?'':'none';$('pz').innerHTML=d.state=='run'?'Pause time':'Resume time';
 $('cm').style.display=open?'block':'none';
 if(!open){seen=0;$('si').pause();return}
 if($('si').paused)play($('si'));
 if(d.pesos>seen){seen=d.pesos;play($('sc'))}
 $('cw').innerHTML=d.wait+' seconds';$('cp').innerHTML='&#8369;'+d.pesos;$('ct').innerHTML='Time bought: '+dur(mins(d.pesos));
}
$('b').onclick=function(){play($('si'));call('insert')};
$('done').onclick=function(){call('done')};
$('pz').onclick=function(){call(d.state=='run'?'pause':'resume')};
$('v').onclick=function(){call('code='+encodeURIComponent($('c').value.replace(/\s/g,'')))};
$('rb').onclick=function(){if(!d.rates){$('msg').innerHTML='Please wait, loading...';return}$('rl').innerHTML='<tr><th>Price</th><th>Time</th><th>Validity</th></tr>'+d.rates.split(' ').map(function(v){var x=v.split(':');return'<tr><td>&#8369;'+x[0]+'</td><td>'+dur(+x[1])+'</td><td>'+(+x[2]?dur(+x[2]):'No expiry')+'</td></tr>'}).join('');$('rm').style.display='block'};
$('close').onclick=function(){$('rm').style.display='none'};
function snd(id,n){get('/up/'+n+'.mp3',function(s){$(id).src=s==200?'/up/'+n+'.mp3':'/'+n+'.wav'})}
snd('sc','coin');snd('si','insert');
get('/up/title.txt',function(s,r){if(s==200){$('ti').textContent=r}});
function info(){get('/cgi-bin/info',function(s,r){var j;try{j=JSON.parse(r)}catch(e){return}
 ['ip','mac','nip','nmac'].forEach(function(k){$(k).textContent=j[k]||'-'});
 $('nst').textContent=j.nip?'Online':j.nmac?'Offline':'Not set up';$('nst').className=j.nip?'on':'off';
 $('lkd').textContent=j.dev||'';$('lkt').textContent=j.buy||'';if(j.burl){$('lku').href=j.burl;$('lku').style.display='inline'}})}
info();setInterval(info,60000);
(function loop(){call('status');setTimeout(loop,d.slot=='open'?400:3000)})();
setInterval(function(){if(d.left>0&&d.state=='run'&&d.slot!='open'){d.left--;clock(d.left)}},1000);
</script>
</body></html>
X
cat > /www/piso/cgi-bin/info <<'X'
#!/bin/sh
. /etc/pisowifi/config
[ -f /usr/share/pisowifi/lic.sh ] && . /usr/share/pisowifi/lic.sh
printf 'Content-Type: application/json\r\nCache-Control: no-store\r\n\r\n'
mac=$(awk -v ip="$REMOTE_ADDR" '$1==ip{print $4}' /proc/net/arp)
nip=; [ -n "$NODE_MAC" ] && nip=$(awk -v m="$NODE_MAC" '$4==m && $3!="0x0"{print $1; exit}' /proc/net/arp)
dev=; command -v devid >/dev/null 2>&1 && dev=$(devid)
printf '{"ip":"%s","mac":"%s","nmac":"%s","nip":"%s","dev":"%s","buy":"%s","burl":"%s"}\n' "$REMOTE_ADDR" "$mac" "$NODE_MAC" "$nip" "$dev" "$(echo $BUY_TEXT | tr -d '"\\')" "$BUY_URL"
X
# gawing hindi nakadepende sa exec permission ng piso ang api at coin
for f in /www/piso/cgi-bin/api /www/piso/cgi-bin/coin; do
  [ -f $f ] && ! grep -q '^piso()' $f && sed -i '1a piso() { sh /usr/sbin/piso "$@"; }' $f
done
chmod +x /www/piso/cgi-bin/* /usr/sbin/piso* 2>/dev/null
[ -f /usr/sbin/piso-watch ] && ! grep -q 'cgi-bin/\*' /usr/sbin/piso-watch && sed -i '/^bad=0; up=/i chmod +x /usr/sbin/piso* /www/piso/cgi-bin/* /etc/init.d/pisowifi 2>/dev/null' /usr/sbin/piso-watch
echo 'PowerFi v2.6' > /etc/pisowifi/version; sed -i 's/PowerFi v[0-9.]*/PowerFi v2.6/g' /www/piso/admin/index.sh
echo 'Done: PowerFi v2.6'

) || exit 1
(
#!/bin/sh
# PowerFi 2.7: copyright footer at isang box na lang ang voucher
I=/www/piso/index.html; A=/www/piso/admin/index.sh
[ -f $I ] && [ -f $A ] || { echo "PowerFi is not installed"; exit 1; }
CR='&copy; 2026 &middot; Powered by: PowerFi &middot; Owner/Developer: Ludwick04'

# ---- portal
if ! grep -q 'id="cr"' $I; then
  cp $I /root/index.html.bak7
  sed -i 's#<div class="row"><input id="c" \(.*\)<button id="v">Use voucher</button></div>#<div class="vb"><input id="c" \1<button id="v">Use voucher</button></div>#' $I
  sed -i 's#^@media(min-width:700px)#\#wrap{width:100%;max-width:440px}\#cr{margin-top:4px;font-size:10.5px;line-height:1.3;opacity:.65}\n.vb{display:flex;margin-top:7px;background:\#fff;border:2px solid \#7c3aed;border-radius:12px;overflow:hidden}.vb input{flex:1.5;min-width:0;border-radius:0;background:\#fff;min-height:40px}.vb button{width:auto;flex:1;min-height:40px;border-radius:0;background:\#7c3aed;padding:0 10px}\n@media(max-height:620px){\#bn{height:15vh;min-height:56px}.card{padding:5px 8px;margin-bottom:5px}\#t{font-size:28px}\#mq{margin:3px 0}button,.vb input{min-height:36px;padding-top:6px;padding-bottom:6px}.row,.vb{margin-top:5px}\#msg{margin-top:3px}\#cr{margin-top:2px}}\n&#' $I
  sed -i 's#@media(min-width:700px){body{padding:24px}#@media(min-width:700px){\#wrap{max-width:900px}body{padding:24px}#' $I
  sed -i 's#^<div id="w"><div id="l">#<div id="wrap"><div id="w"><div id="l">#' $I
  awk -v cr="$CR" '{ if (prev=="</div></div>" && index($0,"<div class=\"pop\" id=\"cm\">")==1) { print "</div></div><div id=\"cr\">" cr "</div></div>" } else if (NR>1) print prev; prev=$0 } END{print prev}' $I > /tmp/i.new
  # ang naunang linyang "</div></div>" ay napalitan na sa itaas kapag tugma; siguraduhing hindi nawala ang laman
  [ -s /tmp/i.new ] && grep -q 'id="cr"' /tmp/i.new && cp /tmp/i.new $I
fi

# ---- admin
if ! grep -q 'id="cr"' $A; then
  cp $A /root/admin.bak7
  last=$(grep -n '^<script>$' $A | tail -1 | cut -d: -f1)
  [ -n "$last" ] && awk -v n=$last -v cr="$CR" 'NR==n{print "<div id=\"cr\">" cr "</div>"} {print}' $A > /tmp/a.new && cp /tmp/a.new $A
  sed -i 's#/\*ICONS\*/#&\#cr{margin:28px 0 10px;text-align:center;font-size:12px;opacity:.6;padding:0 10px}#' $A
fi
echo 'PowerFi v2.7' > /etc/pisowifi/version; sed -i 's/PowerFi v[0-9.]*/PowerFi v2.7/g' $A
echo 'Done: PowerFi v2.7'

) || exit 1
(
#!/bin/sh
# PowerFi 3.0: public-key signatures (walang secret sa router), license at OTA
chmod +x /usr/sbin/piso /usr/sbin/pisod /usr/sbin/piso-net /usr/sbin/piso-clean /etc/init.d/pisowifi /www/piso/cgi-bin/* 2>/dev/null
L=/usr/share/pisowifi/lic.sh; A=/www/piso/admin/index.sh; P=/etc/pisowifi
[ -f $A ] && [ -f /www/piso/admin/ota.sh ] || { echo "PowerFi base is missing"; exit 1; }
mkdir -p /usr/share/pisowifi
cat > /usr/share/pisowifi/ota.pub <<'X'
untrusted comment: powerfi public key
RWT40DNJywgdu4OI6TGrb9JEiSh1gojNQrn6gi1AM1wO3rxyiJ7VAmeT
X
[ -f /usr/share/pisowifi/ota.conf ] || echo 'OTA_URL=""' > /usr/share/pisowifi/ota.conf
OLDSEC=$(grep '^SECRET=.' /tmp/pf.oldsecret 2>/dev/null | head -1)
{
  echo "${OLDSEC:-SECRET=}"; echo TRIAL_DAYS=3
  grep '^BUY_TEXT=' $L 2>/dev/null || echo 'BUY_TEXT="Contact the seller to buy a license."'
  grep '^BUY_URL=' $L 2>/dev/null || echo 'BUY_URL=""'
  echo 'REVOKE_URL=""'
} > /tmp/lic.new
cat >> /tmp/lic.new <<'X'
PUBF=/usr/share/pisowifi/ota.pub
devid() {
  [ -s /tmp/piso/devid ] && { cat /tmp/piso/devid; return; }
  dev=$FACTORY_DEV
  if [ -z "$dev" ]; then for m in /sys/class/mtd/mtd[0-9] /sys/class/mtd/mtd[0-9][0-9]; do [ "$(cat $m/name 2>/dev/null)" = factory ] && { dev=/dev/mtd${m##*mtd}ro; break; }; done; fi
  if [ -r "$dev" ]; then id=$( { dd if=$dev bs=1024 count=64 2>/dev/null; cat /etc/pisowifi/idsalt 2>/dev/null; } | sha256sum | cut -c1-12)
  else id=$( { tr -d ':' < /sys/class/net/br-lan/address; cat /etc/pisowifi/idsalt 2>/dev/null; } | sha256sum | cut -c1-12); fi
  id=$(echo $id | tr a-f A-F); mkdir -p /tmp/piso; echo $id > /tmp/piso/devid; echo $id
}
otabase() { . /usr/share/pisowifi/ota.conf 2>/dev/null; echo "$OTA_URL"; }
vsig() { printf 'untrusted comment: powerfi\n%s\n' "$2" > $D/v.sig; usign -V -m "$1" -p $PUBF -x $D/v.sig >/dev/null 2>&1; }
revfetch() {
  b=$(otabase); [ -n "$b" ] || return 0
  n=$(cut -d. -f1 /proc/uptime); l=$(cat $D/revat 2>/dev/null || echo -99999)
  { [ $((n - l)) -gt 21600 ] || [ $n -lt $l ]; } || return 0
  echo $n > $D/revat
  uclient-fetch -q -T 8 -O $D/rev.tmp "$b/revoked.txt" >/dev/null 2>&1 && uclient-fetch -q -T 8 -O $D/rev.sig "$b/revoked.sig" >/dev/null 2>&1 || return 0
  usign -V -m $D/rev.tmp -p $PUBF -x $D/rev.sig >/dev/null 2>&1 && tr -d '\r' < $D/rev.tmp > $P/revoked
}
hb() {
  [ $(date +%Y) -ge 2026 ] || return 0
  n=$(cut -d. -f1 /proc/uptime); l=$(cat $D/hbat 2>/dev/null || echo -99999)
  { [ $((n - l)) -gt 1800 ] || [ $n -lt $l ]; } || return 0
  echo $n > $D/hbat
  [ -s $P/idseed ] || tr -dc a-f0-9 </dev/urandom | head -c32 > $P/idseed
  sd=$(cat $P/idseed); topic=pf-$(printf '%s|hb' "$sd" | sha256sum | cut -c1-20)
  [ -f $D/bootid ] || tr -dc a-f0-9 </dev/urandom | head -c8 > $D/bootid
  b=$(cat $D/bootid); t=$(date +%s); me=$(devid)
  sig=$(printf '%s|%s|%s|%s' $sd $me $b $t | sha256sum | cut -c1-16)
  uclient-fetch -q -T 8 -O /dev/null --post-data="$me $b $t $sig" "https://ntfy.sh/$topic" >/dev/null 2>&1
  uclient-fetch -q -T 8 -O $D/hb.in "https://ntfy.sh/$topic/raw?poll=1&since=12h" >/dev/null 2>&1 || return 0
  bt=$(( $(date +%s) - n ))
  while read -r i2 b2 t2 s2; do
    [ "$i2" = "$me" ] && [ "$b2" != "$b" ] || continue
    [ "$(printf '%s|%s|%s|%s' $sd $i2 $b2 $t2 | sha256sum | cut -c1-16)" = "$s2" ] || continue
    [ "$t2" -gt $((bt + 120)) ] 2>/dev/null || continue
    tr -dc a-f0-9 </dev/urandom | head -c8 > $P/idsalt; date +%F > $P/clone.flag
    rm -f /tmp/piso/devid $D/lic $D/licat; logger -t powerfi "duplicate Device ID detected, new ID generated"; return 0
  done < $D/hb.in
}
licchk() {
  P=/etc/pisowifi; D=/tmp/piso; mkdir -p $D; st=bad; id=$(devid)
  raw=$(cat $P/license 2>/dev/null | tr -cd 'A-Za-z0-9._-'); has=
  ( revfetch; hb ) 9>&- &
  case $raw in
    PF3-????????-*)
      e=${raw#PF3-}; e=${e%%-*}; case $e in *[!0-9]*) e=0 ;; esac
      sg=${raw#PF3-????????-}; sg=$(printf %s "$sg" | tr '._' '+/')
      while [ $((${#sg} % 4)) -ne 0 ]; do sg="$sg="; done
      printf 'license|%s|%s' "$id" "$e" > $D/lic.msg
      if vsig $D/lic.msg "$sg"; then has=1; st=expired; { [ $(date +%Y%m%d) -le $e ] || [ $(date +%Y) -lt 2026 ]; } && st=ok; fi ;;
    PF-????????-????????????????)
      if [ -n "$SECRET" ]; then
        key=$(echo $raw | tr a-z A-Z); e=${key#PF-}; e=${e%%-*}; h=$(echo ${key##*-} | tr A-Z a-z)
        if [ "$(printf '%s|%s|%s' $SECRET $id $e | sha256sum | cut -c1-16)" = "$h" ]; then has=1; st=expired; { [ $(date +%Y%m%d) -le $e ] || [ $(date +%Y) -lt 2026 ]; } && st=ok; fi
      fi ;;
  esac
  if [ -z "$has" ]; then
    [ -f $P/trial ] || { [ $(date +%Y) -ge 2026 ] && date +%s > $P/trial; }
    if [ -f $P/trial ]; then dl=$((TRIAL_DAYS - ($(date +%s) - $(cat $P/trial)) / 86400)); [ $dl -gt 0 ] && st=trial:$dl
    else st=trial:$TRIAL_DAYS; fi
  fi
  if [ -s $P/revoked ]; then
    grep -qixF "$id" $P/revoked && st=revoked
    [ -n "$raw" ] && grep -qixF "$raw" $P/revoked && st=revoked
  fi
  echo $st > $D/lic; cut -d. -f1 /proc/uptime > $D/licat
}
licok() { [ -f /tmp/piso/lic ] || licchk; case $(cat /tmp/piso/lic) in ok|trial*) return 0 ;; esac; return 1; }
X
chmod 600 /tmp/lic.new; cp /tmp/lic.new $L; rm -f /tmp/piso/devid /tmp/pf.oldsecret
# ang SECRET na lang ay natitira para sa lumang HMAC license; alisin kung walang laman
sed -i 's/^SECRET=$/SECRET=/' $L

# OTA: pinipirmahan ng public key (latest.txt + latest.sig)
cat > /www/piso/admin/ota.sh <<'X'
#!/bin/sh
. /usr/share/pisowifi/auth.sh
. /usr/share/pisowifi/lic.sh
. /usr/share/pisowifi/ota.conf
printf 'Content-Type: text/plain\r\nCache-Control: no-store\r\n\r\n'
cur=$(sed 's/^PowerFi v//' /etc/pisowifi/version)
mf() {
  [ -n "$OTA_URL" ] || { echo "ERR|Update server is not configured"; return 1; }
  rm -f /tmp/ota.mf /tmp/ota.sig
  uclient-fetch -q -T 10 -O /tmp/ota.mf "$OTA_URL/latest.txt" >/dev/null 2>&1; [ -s /tmp/ota.mf ] || { echo "ERR|Cannot reach the update server"; return 1; }
  uclient-fetch -q -T 10 -O /tmp/ota.sig "$OTA_URL/latest.sig" >/dev/null 2>&1
  usign -V -m /tmp/ota.mf -p $PUBF -x /tmp/ota.sig >/dev/null 2>&1 || { echo "ERR|Update signature is invalid"; return 1; }
  set -- $(head -1 /tmp/ota.mf | tr -d '\r'); ver=$1; sha=$2; file=$4
  case "$ver$file" in ""|*[!A-Za-z0-9._-]*) echo "ERR|Invalid update file"; return 1 ;; esac
}
case "$QUERY_STRING" in
  version) echo "v$cur" ;;
  check) mf || exit; if [ "$ver" = "$cur" ]; then echo "OK|You are up to date (v$cur)"; else echo "NEW $ver|Update available: v$ver (installed: v$cur)"; fi ;;
  install)
    [ "$REQUEST_METHOD" = POST ] || exit
    case "$HTTP_REFERER" in "http://$HTTP_HOST/"*|"https://$HTTP_HOST/"*) ;; *) exit ;; esac
    mf || exit
    rm -f /tmp/ota.pkg; uclient-fetch -q -T 90 -O /tmp/ota.pkg "$OTA_URL/$file" >/dev/null 2>&1
    [ "$(sha256sum /tmp/ota.pkg 2>/dev/null | cut -d' ' -f1)" = "$sha" ] || { echo "ERR|Download failed or checksum mismatch"; rm -f /tmp/ota.pkg; exit; }
    echo "Installing v$ver ..." > /tmp/ota.log
    S=setsid; command -v setsid >/dev/null || S=
    $S sh -c 'sh /tmp/ota.pkg >> /tmp/ota.log 2>&1; echo "PowerFi v'$ver'" > /etc/pisowifi/version; echo "EXIT $?" >> /tmp/ota.log' </dev/null >/dev/null 2>&1 9>&- &
    echo "Installing v$ver ..." ;;
  url) echo "$OTA_URL" ;;
  avail) n=$(cut -d. -f1 /proc/uptime); l=$(cat /tmp/ota.chk 2>/dev/null || echo -99999)
    if [ $((n - l)) -gt 21600 ] || [ $n -lt $l ]; then echo $n > /tmp/ota.chk; if mf >/dev/null 2>&1; then echo "$ver" > /tmp/ota.avail; else rm -f /tmp/ota.avail; fi; fi
    [ -s /tmp/ota.avail ] && [ "$(cat /tmp/ota.avail)" != "$cur" ] && cat /tmp/ota.avail ;;
  log) cat /tmp/ota.log 2>/dev/null ;;
esac
X
chmod +x /www/piso/admin/ota.sh
# License tab: tanggapin ang bagong format ng key (PF3-...)
sed -i "/lic) go=license/s/A-Za-z0-9-/A-Za-z0-9._-/; /id=license/s/A-Za-z0-9-/A-Za-z0-9._-/g" $A
sed -i "s/placeholder='PF-XXXXXXXX-XXXXXXXXXXXXXXXX'/placeholder='PF3-YYYYMMDD-...'/" $A
echo 'PowerFi v3.0' > $P/version; sed -i 's/PowerFi v[0-9.]*/PowerFi v3.0/g' $A
piso lic 2>/dev/null
echo "Done: PowerFi v3.0. Device ID: $(. $L; devid)"


# ===== PowerFi v3.2: Reboot button, auto-reboot after OTA, Free Time, Sales tab, portal text + banner, Users tab =====
A=/www/piso/admin/index.sh; P=/etc/pisowifi; I=/www/piso/index.html; S=/usr/sbin/piso
# pf_ins file marker content : ilagay ang content bago ang unang linyang may marker
pf_ins() { awk 'NR==FNR{n=n $0 "\n"; next} !d && index($0,m){printf "%s", n; d=1} {print}' m="$2" "$3" "$1" > /tmp/pf.new && cat /tmp/pf.new > "$1"; }
# pf_rep file old new : palitan ang unang tugma (literal, isang linya)
pf_rep() { O_="$2" N_="$3" awk '{ if(!d && (i=index($0,ENVIRON["O_"]))){ $0=substr($0,1,i-1) ENVIRON["N_"] substr($0,i+length(ENVIRON["O_"])); d=1 } print }' "$1" > /tmp/pf.new && cat /tmp/pf.new > "$1"; }

# --- 1. Firewall: Free Time switch (set na "free" ng interface) ---
if ! grep -q '@free' $P/fw.nft; then
cat > $P/fw.nft <<'PF31F'
table inet piso
delete table inet piso
table inet piso {
  set paid { type ether_addr; flags timeout; }
  set free { type ifname; }
  chain gate { type filter hook forward priority -5;
    iifname @free accept
    iifname "br-lan" ether saddr != @paid drop; }
  chain portal { type nat hook prerouting priority -105;
    iifname @free accept
    iifname "br-lan" meta nfproto ipv4 ether saddr != @paid tcp dport 80 redirect to :80; }
}
PF31F
fi

# --- 2. piso: Free Time (iisang switch para sa lahat ng naka-connect) ---
if ! grep -q 'freetick' $S; then
cat > /tmp/pf.fn <<'PF31P'
FREE=$P/free
freeleft() { # segundong natitira sa Free Time (0 = wala)
  [ -s $FREE ] && [ $(date +%Y) -ge 2026 ] || { echo 0; return; }
  read fe fs < $FREE; fn=$(date +%s)
  if [ ${fe:-0} -gt $fn ]; then echo $((fe - fn)); else echo 0; fi
}
freeapply() { # ihanay ang firewall sa kasalukuyang Free Time
  if [ "$(freeleft)" -gt 0 ]; then nft add element inet piso free '{ "br-lan" }' 2>/dev/null; touch $D/freeon
  else nft delete element inet piso free '{ "br-lan" }' 2>/dev/null; rm -f $D/freeon; fi
}
freetick() { # ipatupad ang Free Time; ilabas ang natitirang segundo
  fl=$(freeleft)
  if [ $fl -gt 0 ] && ! licok; then rm -f $FREE; fl=0; fi
  if [ $fl -gt 0 ]; then [ -f $D/freeon ] || freeapply
  elif [ -f $D/freeon ]; then freeapply; rm -f $FREE; logger -t powerfi "Free Time ended"
  elif [ -s $FREE ] && [ $(date +%Y) -ge 2026 ]; then rm -f $FREE; fi
  echo $fl
}
PF31P
cat > /tmp/pf.case <<'PF31C'
  freeon) licok || exit 5; m=${2:-0}; [ $m -gt 0 ] 2>/dev/null || exit 1; [ $m -gt 43200 ] && m=43200
    [ $(date +%Y) -ge 2026 ] || exit 6
    echo "$(( $(date +%s) + m * 60 )) $(date +%s)" > $FREE; sync; freeapply; logger -t powerfi "Free Time started: $m min" ;;
  freeoff) rm -f $FREE; sync; freeapply; logger -t powerfi "Free Time stopped" ;;
  freeleft) freeleft ;;
  freeapply) freeapply ;;
PF31C
pf_ins $S 'exec 9>$D/lock; flock 9' /tmp/pf.fn
pf_ins $S '  isopen)' /tmp/pf.case
# huwag bawasan ang bayad na oras habang Free Time; ipatupad ang Free Time bawat tick
pf_rep $S 'here=$(present); d=$((t - last))' 'here=$(present); d=$((t - last)); fl=$(freetick); [ $fl -gt 0 ] && d=0'
# pagkatapos ng restart/reboot, ibalik ang Free Time sa firewall
pf_rep $S 'done < $P/users ;;' 'done < $P/users; freeapply ;;'
# ipakita sa portal kung may Free Time
pf_rep $S '\"state\":\"$st\",' '\"state\":\"$st\",\"free\":$(freeleft),'
fi

# --- 3. Users tab: lahat ng naka-connect (may oras o naka Free Time) + Free Time controls ---
cat > /usr/share/pisowifi/users.sh <<'PF31U'
# Users tab: sessions + mga device na naka Free Time
fr=$(piso freeleft 2>/dev/null); fr=${fr:-0}
here=$(piso online 2>/dev/null); seen=" "
fmt() { s=${1:-0}
  if [ $s -ge 86400 ]; then echo "$((s / 86400))d $((s % 86400 / 3600))h"
  elif [ $s -ge 3600 ]; then echo "$((s / 3600))h $((s % 3600 / 60))m"
  elif [ $s -ge 60 ]; then echo "$((s / 60))m"
  else echo "&lt;1m"; fi; }
nm() { awk -v m=$1 '$2==m{print $4}' /tmp/dhcp.leases 2>/dev/null | tr -cd 'A-Za-z0-9._-'; }
if [ $fr -gt 0 ]; then
  fe=$(date -d @$(( $(date +%s) + fr )) '+%b %e, %I:%M %p' 2>/dev/null)
  fst="<span class='badge run'>ACTIVE</span> <b>$(fmt $fr)</b> left <small>(ends $fe)</small>"
else fst="<span class='badge pause'>OFF</span>"; fi
echo '</section><section id=users>'
cat <<H
<div class=c><h3>Free Time</h3><p>Status: $fst</p>
<form method=post style="display:flex;flex-wrap:wrap;gap:6px;align-items:center"><input type=hidden name=a value=freeon>Duration <input type=number name=n id=ftn value=1 min=1 max=999 required style="width:5.5em"><select name=u id=ftu><option value=m>minutes<option value=h selected>hours<option value=d>days</select><button>Start Free Time</button></form>
<p><button type=button onclick="ftq(30,'m')">30 min</button><button type=button onclick="ftq(1,'h')">1 hr</button><button type=button onclick="ftq(3,'h')">3 hrs</button><button type=button onclick="ftq(6,'h')">6 hrs</button><button type=button onclick="ftq(12,'h')">12 hrs</button><button type=button onclick="ftq(1,'d')">1 day</button><button type=button onclick="ftq(3,'d')">3 days</button></p>
<form method=post onsubmit="return confirm('Stop Free Time now?')"><input type=hidden name=a value=freeoff><button class=x>Stop Free Time</button></form>
<small>During Free Time everyone connected to the WiFi gets internet without coins, and customers' paid time does not run down. Starting again replaces the current Free Time. Maximum 30 days.</small></div>
<script>function ftq(n,u){ftn.value=n;ftu.value=u}</script>
H
echo "<div class=c><h3>Users / Sessions</h3><table><tr><th>Device</th><th>Time</th><th>Status</th><th>Action</th></tr>"
for x in /tmp/piso/u/*; do [ -f $x ] || continue; m=${x##*/}; read l s < $x; seen="$seen$m "
  name=$(nm $m); h="<input type=hidden name=m value=$m>"; t=pause; [ $s = pause ] && t=resume
  case $s in run) bd="<span class='badge run'>CONNECTED</span>" ;; pause) bd="<span class='badge pause'>PAUSED</span>" ;; *) bd="<span class='badge frozen'>FROZEN</span>" ;; esac
  if [ $s = run ] && [ $fr -gt 0 ]; then tc="<b style='color:#4ade80'>Free Time</b><br><small>$(fmt $l) saved</small>"; else tc=$(fmt $l); fi
  echo "<tr><td>${name:-?}<br><small>$m</small></td><td>$tc</td><td>$bd</td><td><form method=post>$h<input type=hidden name=a value=adj><input type=number name=n placeholder='+/- min' required><button>Edit time</button></form><form method=post>$h<button name=a value=$t>$t</button><button name=a value=kick class=x>Kick</button></form></td></tr>"
done
if [ $fr -gt 0 ]; then for m in $here; do
  case "$seen" in *" $m "*) continue ;; esac; seen="$seen$m "
  name=$(nm $m); h="<input type=hidden name=m value=$m>"
  echo "<tr><td>${name:-?}<br><small>$m</small></td><td><b style='color:#4ade80'>Free Time</b><br><small>$(fmt $fr) left</small></td><td><span class='badge run'>CONNECTED</span></td><td><form method=post>$h<input type=hidden name=a value=adj><input type=number name=n placeholder='+/- min' required><button>Edit time</button></form></td></tr>"
done; fi
PF31U
if ! grep -q 'pisowifi/users.sh' $A; then
  sed -i "/^echo '<\/section><section id=users>/,/^done\$/c\\
. /usr/share/pisowifi/users.sh" $A
fi

# --- 4. Admin: Sales tab, Free Time / Reboot actions, Reboot card ---
cat > /www/piso/admin/sales.sh <<'PF31S'
#!/bin/sh
. /usr/share/pisowifi/auth.sh
L=/etc/pisowifi/sales.log; touch $L
printf 'Content-Type: text/html; charset=utf-8\r\nCache-Control: no-store\r\n\r\n'
r=$(echo "$QUERY_STRING" | sed -n 's/^r=\([a-z]*\).*/\1/p')
t=$(date +%s); dw=$(date +%u)
dd() { date -d @$1 +%F; }
case $r in
  yesterday) a=$(dd $((t - 86400))); b=$a; lb=Yesterday ;;
  week) a=$(dd $((t - (dw - 1) * 86400))); b=$(dd $t); lb="This week" ;;
  lastweek) a=$(dd $((t - (dw + 6) * 86400))); b=$(dd $((t - dw * 86400))); lb="Last week" ;;
  lastmonth) day=$(date +%d); day=${day#0}; lm=$(dd $((t - day * 86400))); a=${lm%-*}-01; b=$lm; lb="Last month" ;;
  lastyear) y=$(( $(date +%Y) - 1 )); a=$y-01-01; b=$y-12-31; lb="Last year" ;;
  *) a=$(dd $t); b=$a; lb=Today ;;
esac
set -- $(awk -v a=$a -v b=$b '$1>=a && $1<=b {T+=$4; n++; if($5=="coin")C+=$4; else V+=$4} END{print T+0, C+0, V+0, n+0}' $L)
echo "<p><b>$lb</b> <small>($a to $b)</small></p>"
echo "<div class=g><div class=c>Total<b class=n>₱$1</b></div><div class=c>Coin<b class=n>₱$2</b></div><div class=c>Voucher<b class=n>₱$3</b></div><div class=c>Transactions<b class=n>$4</b></div></div>"
if [ "$4" = 0 ]; then echo "<p>No sales for this period.</p>"; exit; fi
echo "<h3 style='margin-top:1em'>By day</h3><table><tr><th>Date</th><th>Coin ₱</th><th>Voucher ₱</th><th>Total ₱</th></tr>"
awk -v a=$a -v b=$b '$1>=a && $1<=b {d[$1]+=$4; if($5=="coin")c[$1]+=$4; else v[$1]+=$4} END{for(k in d) print k, c[k]+0, v[k]+0, d[k]}' $L | sort -r | awk '{print "<tr><td>"$1"</td><td>"$2"</td><td>"$3"</td><td><b>"$4"</b></td></tr>"}'
echo "</table><h3 style='margin-top:1em'>Details</h3><table><tr><th>Date</th><th>Time</th><th>Device</th><th>Type</th><th>₱</th></tr>"
LS=/tmp/dhcp.leases; [ -s $LS ] || LS=/dev/null
awk -v a=$a -v b=$b -v ls=$LS 'FILENAME==ls{x=$4; gsub(/[^A-Za-z0-9._-]/,"",x); N[$2]=x; next} $1>=a && $1<=b {nm=N[$3]; if(nm=="")nm="?"; print $1, $2, $3, nm, $5, $4}' $LS $L | sort -r | head -300 | awk '{print "<tr><td>"$1"</td><td>"$2"</td><td>"$4"<br><small>"$3"</small></td><td>"$5"</td><td>"$6"</td></tr>"}'
echo "</table>"
[ "$4" -gt 300 ] && echo "<small>Showing the latest 300 of $4 records.</small>"
exit 0
PF31S
chmod +x /www/piso/admin/sales.sh
grep -q 'sales.sh' /usr/share/pisowifi/auth.sh || pf_rep /usr/share/pisowifi/auth.sh '*clean.sh)' '*clean.sh|*sales.sh)'

if ! grep -q 'id=saleslog' $A; then
cat > /tmp/pf.sec <<'PF31T'
<section id=saleslog><style>#saleslog::before{content:"Sales log"}.x2{background:#334155}nav a[href="#saleslog"]{--i:url("data:image/svg+xml,%3Csvg%20xmlns%3D%27http%3A//www.w3.org/2000/svg%27%20viewBox%3D%270%200%2024%2024%27%20fill%3D%27none%27%20stroke%3D%27black%27%20stroke-width%3D%271.8%27%20stroke-linecap%3D%27round%27%20stroke-linejoin%3D%27round%27%3E%3Cpath%20d%3D%27M5%2020V11M12%2020V4M19%2020v-6%27/%3E%3C/svg%3E")}</style>
<div class=c><h3>Sales log</h3><div id=sf><button type=button data-r=today onclick="sload('today')">Today</button><button type=button data-r=yesterday onclick="sload('yesterday')">Yesterday</button><button type=button data-r=week onclick="sload('week')">This week</button><button type=button data-r=lastweek onclick="sload('lastweek')">Last week</button><button type=button data-r=lastmonth onclick="sload('lastmonth')">Last month</button><button type=button data-r=lastyear onclick="sload('lastyear')">Last year</button></div><div id=sr style="margin-top:.8em"></div></div></section>
PF31T
pf_ins $A '<section id=vouchers>' /tmp/pf.sec
sed -i 's|<a href="#users">Users</a>|&<a href="#saleslog">Sales</a>|' $A
fi

if ! grep -q 'rbt()' $A; then
cat > /tmp/pf.js <<'PF31J'
<script>
var scur='today';
function sload(r){scur=r;var b=document.querySelectorAll('#sf button');for(var i=0;i<b.length;i++)b[i].className=b[i].getAttribute('data-r')==r?'':'x2';sr.innerHTML='Loading...';fetch('/admin/sales.sh?r='+r,{cache:'no-store'}).then(function(x){return x.text()}).then(function(t){sr.innerHTML=t}).catch(function(){sr.textContent='Cannot load sales. Refresh the page.'})}
addEventListener('hashchange',function(){if(location.hash=='#saleslog')sload(scur)});if(location.hash=='#saleslog')sload(scur);
function rbt(){if(!confirm('Reboot the router now? Customers lose internet for about 1-2 minutes. Remaining time of customers is saved.'))return;
fetch('/admin/',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body:'a=reboot'}).catch(function(){});
document.body.insertAdjacentHTML('beforeend','<div style="position:fixed;top:0;right:0;bottom:0;left:0;background:rgba(0,0,0,.85);color:#fff;display:flex;align-items:center;justify-content:center;text-align:center;z-index:99;font-size:1.2em;padding:1em">Router is restarting...<br>This page reloads when it is back.</div>');
var dn=0,h=setInterval(function(){fetch('/admin/net.sh',{cache:'no-store'}).then(function(r){if(dn&&r.ok){clearInterval(h);location.reload()}}).catch(function(){dn=1})},3000)}
</script>
PF31J
pf_ins $A '<div id="cr">' /tmp/pf.js
pf_rep $A '</div><div class=c><h3>Reset</h3>' '</div><div class=c><h3>Reboot router</h3><p>Restart the router now. Customers get disconnected for about 1-2 minutes.</p><button type=button class=x onclick="rbt()">Reboot router</button></div><div class=c><h3>Reset</h3>'
fi

if ! grep -q 'freeon)' $A; then
cat > /tmp/pf.act <<'PF31A'
    freeon) go=users; n=$(num n); case "$(f u)" in d) k=1440 ;; m) k=1 ;; *) k=60 ;; esac
      t=$(( ${n:-0} * k )); [ $t -gt 43200 ] && t=43200; [ $t -gt 0 ] && piso freeon $t ;;
    freeoff) go=users; piso freeoff ;;
    reboot) go=system; sync; piso save; (sleep 3; reboot) >/dev/null 2>&1 & ;;
PF31A
pf_ins $A '    reset) (sleep 3;' /tmp/pf.act
fi

# --- 5. OTA: kusang mag-reboot pagkatapos ng update (tama na ang EXIT code) ---
pf_rep $A "'ONLINE'" "'CONNECTED'"
pf_rep $A "Install the update now? The admin page may be unavailable for about a minute." "Install the update now? The router will restart by itself afterwards (offline for about 1-2 minutes)."
pf_rep $A 'if(/EXIT \d+/.test(l)||++n>100){clearInterval(h);setTimeout(function(){location.reload()},1500)}' "if(/EXIT 0/.test(l)){clearInterval(h);ol.textContent=l+'\\nUpdate installed. The router is restarting to apply it. This page reloads when the router is back (about 1-2 minutes).';var dn=0,hh=setInterval(function(){fetch('/admin/net.sh',{cache:'no-store'}).then(function(r){if(dn&&r.ok){clearInterval(hh);location.reload()}}).catch(function(){dn=1})},3000)}else if(/EXIT [1-9]/.test(l)||++n>100){clearInterval(h)}"
pf_rep /www/piso/admin/ota.sh "echo \"PowerFi v'\$ver'\" > /etc/pisowifi/version; echo \"EXIT \$?\" >> /tmp/ota.log'" "rc=\$?; [ \$rc = 0 ] && echo \"PowerFi v'\$ver'\" > /etc/pisowifi/version; echo \"EXIT \$rc\" >> /tmp/ota.log'"

# --- 6. Portal: naka-gitna na hindi gumagalaw na teksto (max 100), banner 5:2, Free Time ---
pf_rep $A "head -c 120" "head -c 100"
pf_rep $A '<h3>Scrolling text</h3>' '<h3>Portal message (fixed, centered, max 100 characters)</h3>'
if ! grep -q 'aspect-ratio:5/2' $I; then
pf_rep $I '#mq{overflow:hidden;white-space:nowrap;font-size:1.1em;font-weight:bold;color:#facc15;margin:5px 0}#mq span{display:inline-block;padding-left:100%;animation:r 12s linear infinite}@keyframes r{to{transform:translateX(-100%)}}' '#mq{text-align:center;font-size:1.1em;font-weight:bold;color:#facc15;margin:6px 0;line-height:1.3;overflow-wrap:anywhere;max-height:5.2em;overflow:hidden}#mq span{display:block}'
pf_rep $I '#bn{display:block;width:100%;height:19vh;min-height:70px;max-height:230px;object-fit:cover;border-radius:12px}' '#bn{display:block;width:100%;height:auto;aspect-ratio:5/2;object-fit:cover;border-radius:12px}'
pf_rep $I '#bn{height:15vh;min-height:56px}' ''
pf_rep $I '#bn{height:34vh}' ''
pf_rep $I "if(s==200){\$('ti').textContent=r}" "if(s==200){\$('ti').textContent=r.replace(/\\s+\$/,'').slice(0,100)}"
pf_rep $I '<div class="sm" id="exl"></div>' '<div class="sm" id="exl"></div><div class="sm" id="fr" style="color:#4ade80;font-weight:bold"></div>'
cat > /tmp/pf.pj <<'PF31Q'
<script>
(function(){var o=show;show=function(a){o(a);var f=d.free|0;
$('fr').innerHTML=f>0?'&#127881; FREE TIME: '+dur(Math.ceil(f/60))+' left':'';
if(f>0&&!d.left){$('st').className='on';$('st').innerHTML='&#9679; Free Time'}}})();
</script>
PF31Q
pf_ins $I '</body></html>' /tmp/pf.pj
fi


# --- 7b. Native UART: mas matibay na pisod (hanap ng tamang GPIO bank, retry, diagnostics) ---
cat > /usr/sbin/pisod <<'PF32D'
#!/bin/sh
. /etc/pisowifi/config
[ "$COIN_MODE" = nodemcu ] && while :; do n=0; while [ $n -lt 200 ]; do piso tick; sleep 3; n=$((n+1)); done; piso save; done
D=/tmp/piso; mkdir -p $D
SYS=${SYS:-/sys/class/gpio}; DBG=${DBG:-/sys/kernel/debug/gpio}; PMX=${PMX:-/sys/kernel/debug/pinctrl}
say() { echo "$(date +%T) $*" >> $D/uart.log; logger -t powerfi-uart "$*"; }
status() { echo "$*" > $D/uart.status; }
: > $D/uart.log
gbase() { # base ng GPIO bank 0 (nandito ang UART1 pins): unahin ang debugfs, tapos sysfs, tapos pinakamababang base
  b=$(sed -n 's/^gpiochip\([0-9]*\): GPIOs \([0-9]*\)-\([0-9]*\),.*/\1 \2 \3/p' $DBG 2>/dev/null | awk '$3-$2==31{print $1, $2}' | sort -n | head -1 | cut -d' ' -f2)
  if [ -z "$b" ]; then
    b=$(for c in $SYS/gpiochip*; do [ -d $c ] && [ "$(cat $c/ngpio 2>/dev/null)" = 32 ] || continue
      i=$(basename "$(readlink -f $c/device 2>/dev/null)" | sed -n 's/^gpiochip\([0-9]*\)$/\1/p'); echo "${i:-999} $(cat $c/base)"; done | sort -n -k1,1 -k2,2 | head -1 | cut -d' ' -f2)
  fi
  echo $b
}
pinmux() { # gawing GPIO ang UART1 pins
  mount | grep -q debugfs || mount -t debugfs debugfs /sys/kernel/debug 2>/dev/null
  ok=0
  for f in $PMX/*/pinmux-select; do [ -e $f ] || continue
    if { echo "uart1 gpio" > $f; } 2>$D/pm.err; then ok=1; else say "pinmux $f: $(tr -d '\n<>&' < $D/pm.err)"; fi
  done
  [ $ok = 1 ] || say "walang tumanggap na pinmux-select para sa uart1 (ituloy kung GPIO na ang pins)"
}
setup_gpio() {
  pinmux
  [ -e $SYS/export ] || { say "walang $SYS/export: walang GPIO sysfs sa build na ito"; status "ERROR: kernel has no GPIO sysfs"; return 1; }
  base=$(gbase)
  if [ -z "$base" ]; then say "walang nakitang GPIO bank na 32 pins"; head -8 $DBG 2>/dev/null | while read l; do say "gpio: $l"; done; status "ERROR: no GPIO bank found"; return 1; fi
  rx=$((base + COIN_GPIO)); tx=$((base + SLOT_GPIO))
  for g in $rx $tx; do
    [ -d $SYS/gpio$g ] || { echo $g > $SYS/export; } 2>$D/ex.err || say "export gpio$g: $(tr -d '\n<>&' < $D/ex.err)"
  done
  [ -d $SYS/gpio$rx ] && [ -d $SYS/gpio$tx ] || { say "hindi ma-export ang gpio$rx/gpio$tx (baka gamit ng ibang driver)"; status "ERROR: cannot export gpio$rx / gpio$tx"; return 1; }
  echo in > $SYS/gpio$rx/direction
  say "OK base=$base COIN=gpio$rx (value $(cat $SYS/gpio$rx/value 2>/dev/null)) SLOT=gpio$tx"
  status "OK (bank base $base, COIN gpio$rx, SLOT gpio$tx)"
  return 0
}
# habang hindi pa handa ang GPIO, patuloy pa ring tumatakbo ang oras ng mga customer
until setup_gpio; do i=0; while [ $i -lt 3 ]; do piso tick; sleep 5; i=$((i+1)); done; done
exec ucode -R /usr/share/pisowifi/coin.uc $rx $tx $OPEN_LEVEL
PF32D
chmod +x /usr/sbin/pisod
grep -q 'uart.status' $A || pf_rep $A '<section id=coin><div class=c><h3>Coinslot</h3>' '<section id=coin><div class=c><h3>Coinslot</h3>$(u_=/tmp/piso/uart.status; [ -s $u_ ] && echo "<p><small>Native UART: $(cat $u_)</small></p>")'

# --- 7. Kusang reboot pagkatapos ng OTA at bagong bersyon ---
echo 'PowerFi v3.2' > $P/version; sed -i 's/PowerFi v[0-9.]*/PowerFi v3.2/g' $A
piso save 2>/dev/null; /etc/init.d/pisowifi restart >/dev/null 2>&1
echo 'Done: PowerFi v3.2'

) || exit 1
echo "TAPOS NA LAHAT: PowerFi v3.2"
