lang en_US
keyboard --xlayouts='us'
timezone America/Phoenix --utc
rootpw $TREEPW --iscrypted
reboot
text
#cdrom
url --url="http://$NGINX_IP/$REPOPATH"
#url --url="http://192.168.10.1/rhel"
ignoredisk --only-use=vda
bootloader --append="rhgb quiet"
autopart
zerombr
clearpart --linux --initlabel --drives=vda
network --device=ens3 --hostname=tree --bootproto=dhcp
firstboot --disable
selinux --enforcing
firewall --enabled --ssh
%post  
cat << EOF > /var/www/html/index.html
Hello world!
EOF
cat << EOF > /etc/exports
0.0.0.0:/home/$AUTOFS_USER
EOF
useradd -m $AUTOFS_USE
autofs_password=$(tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 20)
echo "MyImportantPassword!" > /home/$AUTOFS_USER
%end
%packages
@^graphical-server-environment
@web-server
@network-server
@file-server
@standard
%end
