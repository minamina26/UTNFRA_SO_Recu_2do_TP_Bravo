#!/bin/bash

sudo fdisk /dev/sdc << EOF
n
p
1

+1800M
t
8e
w
EOF

sudo fdisk /dev/sdd << EOF
n
p
1

+512M
t
82
w
EOF

echo 
echo "mis particiones"
sudo fdisk -l /dev/sdc
sudo fdisk -l /dev/sdd

sudo wipefs -a /dev/sdc1

sudo pvcreate /dev/sdc1

sudo vgcreate vg_datos /dev/sdc1

sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos

sudo mkfs.ext4 /dev/mapper/vg_datos-lv_docker
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_multimedia

sudo mkdir -p /Multimedia
sudo mount /dev/mapper/vg_datos-lv_docker /var/lib/docker
sudo mount /dev/mapper/vg_datos-lv_multimedia /Multimedia

sudo mkswap /dev/sdd1
sudo swapon /dev/sdd1

sudo systemctl restart docker
sudo systemctl status docker --no-pager

echo
echo "verificacion"
lsblk
sudo pvs
sudo vgs
sudo lvs
df -h /var/lib/docker /Multimedia
swapon --show
cat <<FIN >> /etc/fstab
/dev/mapper/vg_datos-lv_docker /var/lib/docker ext4 defaults 0 0
/dev/mapper/vg_datos-lv_multimedia /Multimedia ext4 defaults 0 0
UUID=8e360794-2289-49ab-81e7-81a94914b3c6 none swap sw 0 0
FIN
