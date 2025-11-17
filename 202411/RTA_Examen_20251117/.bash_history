sudo whoami
git clone https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
cd UTN-FRA_SO_Examenes/202411/
./script_Precondicion.sh
source ~/.bashrc && history -a
ls -l ~
cd
git --version
sudo apt install -y tree
sudo apt update
sudo apt install tree -y
tree --version
sudo apt update
sudo apt install -y ansible
ansible --version
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc podman-docker containerd runc | cut -f1)
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
docker --version
sudo docker run hello-world
ls -l
tree -L 2
lsblk
sudo fdisk /dev/sdb
lsblk
sudo fdisk /dev/sdd
lsblk
sudo pvcreate /dev/sdd1
sudo vgcreate vg_datos /dev/sdd1
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo mkdir -p /var/lib/docker
sudo mkdir -p /Multimedia
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia
sudo mkswap /dev/sdb1
sudo swapon /dev/sdb1
echo "/dev/vg_datos/lv_docker      /var/lib/docker   ext4   defaults   0 0" | sudo tee -a /etc/fstab
echo "/dev/vg_datos/lv_multimedia  /Multimedia       ext4   defaults   0 0" | sudo tee -a /etc/fstab
echo "/dev/sdb1   none   swap   sw   0 0" | sudo tee -a /etc/fstab
lsblk
df -h
free -m
history -a
