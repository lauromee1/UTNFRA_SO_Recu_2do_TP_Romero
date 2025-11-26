# Punto A
sudo fdisk /dev/sdd << EOF
n
p
1

+512M
t
82
n
p
2


w
EOF

sudo mkswap /dev/sdd1
sudo swapon /dev/sdd1

sudo pvcreate /dev/sdc /dev/sdd2

sudo vgcreate vg_datos /dev/sdc /dev/sdd2

sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos

sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia

sudo mkdir -p /var/lib/docker
sudo mkdir -p /Multimedia

sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia

cat << FIN >> /etc/fstab
/dev/vg_datos/lv_docker     /var/lib/docker   ext4   defaults  0 2
/dev/vg_datos/lv_multimedia /Multimedia       ext4   defaults  0 2
/dev/sdd1                   none              swap    sw       0 0
FIN

