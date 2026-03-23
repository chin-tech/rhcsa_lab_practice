#!/usr/bin/env bash

SCRIPT_PATH=$(dirname "$(readlink -f $0)")
ISO_LOCATION=$(realpath $1)
proceed=true
packages="dnsmasq nginx syslinux envsubst"
for pkg in $packages; do
   if ! which $pkg >/dev/null; then
      echo "[!] Package needed: $pkg"
      proceed=false
   fi
done

if [[ ! -f "$ISO_LOCATION" ]]; then
   echo "[!] Include the iso location path as the first argument"
   proceed=false
fi

if ! $proceed; then
   exit 1
fi

if [[ $UID -ne 0 ]]; then
   echo "Run as root for package configuration"
   exit 1
fi

sed -i -e '/sendfile/s/off/on' -e '/tcp_nopush/s/off/on' /etc/nginx/nginx.conf
cat << EOF > /etc/dnsmasq.conf
interface=br0
bind-interfaces
dhcp-range=192.168.10.50,192.168.10.60,12h

dhcp-boot=pxelinux.0
enable-tftp
tftp-root=/srv/tftp
EOF

mkdir -p /srv/tftp/pxelinux.cfg /srv/http/rhel10 /srv/http/ks

mount $ISO_LOCATION /srv/http/rhel10
init_files="initrd.img vmlinuz"
sys_linux_files="ldlinux.c32 libutil.c32 menu.c32 pxelinux.0"
for f in $sys_linux_files; do
   cp /usr/lib/syslinux/bios/$f /srv/tftp/
done
for f in $init_files; do
   cp /srv/http/rhel10/images/pxeboot/$f /srv/tftp/
done

cat << EOF > /srv/tftp/pxelinux.cfg/default
UI menu.c32
PROMPT 0
TIMEOUT 100

MENU TITLE ==RHCSA LAB KICKSTART MENU==

LABEL tree
  MENU LABEL Install the Tree (server)
  KERNEL vmlinuz
  APPEND initrd=initrd.img inst.repo=http://192.168.10.1/rhel10 inst.ks=http://192.168.10.1/ks/tree.ks ip=dhcp console=tty0 console=ttyS0,115200n8


LABEL apples
  MENU LABEL Install Apples (node1)
  KERNEL vmlinuz
  APPEND initrd=initrd.img inst.repo=http://192.168.10.1/rhel10 inst.ks=http://192.168.10.1/ks/apples.ks ip=dhcp console=tty0 console=ttyS0,115200n8


LABEL oranges
  MENU LABEL Install Oranges (node2)
  KERNEL vmlinuz
  APPEND initrd=initrd.img inst.repo=http://192.168.10.1/rhel10 inst.ks=http://192.168.10.1/ks/oranges.ks ip=dhcp console=tty0 console=ttyS0,115200n8
EOF

# Network Setup

ip link add name br0 type bridge
ip addr add 192.168.10.1/24 dev br0
ip link set br0 up

systemctl start nginx
systemctl start dnsmasq

###############################
# Template Configuration
##############################

for tpl in tree apples oranges; do
   envsubst < $SCRIPT_PATH/../ks_templates/$tpl > /srv/http/ks/$tpl.ks
done
