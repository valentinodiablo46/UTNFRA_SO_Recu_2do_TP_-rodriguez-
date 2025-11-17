#!/bin/bash

sudo fdisk /dev/sdb <<EOF
n
p
1

+512M
t
82
w
EOF

sudo fdisk /dev/sdd <<EOF
n
p
1


t
8e
w
EOF

sudo pvcreate /dev/sdd1
sudo vgcreate vg_datos /dev/sdd1
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos

sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia

sudo mkswap /dev/sdb1
sudo swapon /dev/sdb1

sudo mkdir -p /var/lib/docker
sudo mkdir -p /Multimedia

sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia

echo "/dev/vg_datos/lv_docker      /var/lib/docker   ext4   defaults   0 0" | sudo tee -a /etc/fstab
echo "/dev/vg_datos/lv_multimedia  /Multimedia       ext4   defaults   0 0" | sudo tee -a /etc/fstab
echo "/dev/sdb1   none   swap   sw   0 0" | sudo tee -a /etc/fstab

