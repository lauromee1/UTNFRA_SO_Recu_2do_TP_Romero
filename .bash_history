git --version
git clone https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
./UTN-FRA_SO_Examenes/202411/script_Precondicion.sh
source ~/.bashrc
sudo apt update
sudo apt install tree -y
$ sudo apt update
$ sudo apt install software-properties-common
$ sudo add-apt-repository --yes --update ppa:ansible/ansible
$ sudo apt install ansible
$ sudo apt install software-properties-common -y
sudo apt install software-properties-common -y
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install ansible -y
ansible --version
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
ls -l
pwd
sudo fdisk -l
sudo fdisk /dev/sdd
sudo fdisk -l
sudo mkswap /dev/sdd1
sudo swapon /dev/sdd1
free -h
sudo pvcreate /dev/sdc /dev/sdd2
sudo pvs
sudo vgcreate vg_datos /dev/sdc /dev/sdd2
sudo vgs
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos
sudo lvs
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo fdisk -l
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo fdisk -l
sudo mkdir -p /var/lib/docker
sudo mkdir -p /Multimedia
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia
mount | grep vg_datos
sudo lsblk -f
df -h
sudo su
cd ~/RTA_Examen_20251125
pwd
vim Punto_A.sh
sudo chmod +x Punto_A.sh 
ls -l
cd ..
ls -l
cd UTN-FRA_SO_Examenes/
ls -l
cd 202411/
ls -l
cd bash_script/
ls -l
cat Lista_Animales.txt 
cd ..
vim ~/clasif_animales.sh
sudo chmod +x ~/clasif_animales.sh
ls -l
./clasif_animales.sh
vim ~/clasif_animales.sh
ls -l
vim ~/clasif_animales.sh
./clasif_animales.sh
./clasif_animales.sh /home/lr/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
vim ~/clasif_animales.sh
sudo chmod +x ~/clasif_animales.sh
./clasif_animales.sh /home/lr/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
tree /tmp/Animales
vim ~/clasif_animales.sh
sudo chmod +x ~/clasif_animales.sh
./clasif_animales.sh /home/lr/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
tree /tmp/Animales
vim ~/clasif_animales.sh
sudo chmod +x ~/clasif_animales.sh
rm -rf /tmp/Animales
./clasif_animales.sh /home/lr/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
tree $HOME/RTA_Examen_$(date +%Y%m%d)
rm -rf /tmp/Animales
vim ~/clasif_animales.sh
./clasif_animales.sh /home/lr/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
tree /tmp/Animales
tree $HOME/RTA_Examen_$(date +%Y%m%d)
ls-l
ls -l
cd RTA_Examen_20251125
ls -l
cd ..
cd RTA_Examen_20251126
ls -l
mv ~/RTA_Examen_20251126/* ~/RTA_Examen_20251125/
ls -l
rmdir ~/RTA_Examen_20251126
ls -l
cd ..
ls -l
cd RTA_Examen_20251125/
ls -l
pwd
vim Punto_B.sh 
sudo chmod +x ~/RTA_Examen_20251125/Punto_B.sh
./Punto_B.sh /home/lr/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
ls -l
cd ..
cd UTN-FRA_SO_Examenes/
ls -l
cd 202411/
ls -l
cd docker/
pwd
ls -l
cd web/
ls -l
vim index.html 
cd file/
ls -l
cat info.txt 
id -u
sudo grep lr /etc/shadow
vim info.txt 
cd ..
docker login
docker login -u lautaroromero
docker build -t lautaroromero/web2-romero:latest .
sudo docker build -t lautaroromero/web2-romero:latest .
sudo mkdir -p /var/lib/docker/tmp
sudo docker build -t lautaroromero/web2-romero:latest .
vim dockerfile
sudo docker build -t lautaroromero/web2-romero:latest .
sudo mkdir -p /var/lib/docker/buildkit/containerd-overlayfs/cachemounts
sudo docker build -t lautaroromero/web2-romero:latest .
sudo docker push lautaroromero/web2-romero:latest
sudo docker login -u lautaroromero
sudo docker push lautaroromero/web2-romero:latest
ls -l
vim docker-compose.yml
ls -l
cd web
ls -l
cat index.html 
cd ..
sudo docker exec web2_container cat /usr/share/nginx/html/file/info.txt
sudo docker compose up -d
sudo systemctl restart docker
sudo systemctl status docker
sudo docker compose up -d
curl localhost:81
sudo docker exec web2_container cat /usr/share/nginx/html/file/info.txt
sudo docker compose down
cd ..
ls -l
cd ..
ls -l
cd RTA_Examen_20251126
ls -l
cd ..
cd RTA_Examen_20251125
ls -l
cd
ls -l
rm -r RTA_Examen_20251126
ls -l
cd RTA_Examen_20251125/
ls -l
vim Punto_C.sh 
sudo chmod +x ~/RTA_Examen_20251125/Punto_C.sh
ls -l
cd
cd UTN-FRA_SO_Examenes/
cd 202411/
ls -l
cd ansible/
ls -l
ansible-galaxy init 2PRecuperatorio Crea_Carpetas_romero Cambia_Propiedad_romero Sudoers_romero
ansible-galaxy init 2PRecuperatorio
ansible-galaxy init Crea_Carpetas_romero
ansible-galaxy init Cambia_Propiedad_romero
ansible-galaxy init Sudoers_romero
ls -l
mv 2PRecuperatorio roles/
cd roles/
ls -l
cd ..
mv Crea_Carpetas_romero roles/
mv Cambia_Propiedad_romero roles/
mv Sudoers_romero roles/
cd roles/
ls -l
cd ..
ls -l
rm -r 2PRecuperatorio
ls -l
cd roles/
ls -l
cd ..
ls -l
ansible-playbook playbook.yml
vim playbook.yml
ansible-playbook playbook.yml
vim playbook.yml
ansible-playbook playbook.yml
cd roles/
ls -l
cd 2PRecuperatorio/
ls -l
cd tasks/
ls -l
vim main.yml 
cd ..
ansible-playbook playbook.yml
vim playbook.yml 
vim roles/Crea_Carpetas_romero/tasks/main.yml
vim playbook.yml 
ansible-playbook playbook.yml
vim playbook.yml 
ansible-playbook playbook.yml
vim playbook.yml 
ansible-playbook playbook.yml
vim roles/Crea_Carpetas_romero/tasks/main.yml
vim roles/Cambia_Propiedad_romero/tasks/main.yml
vim roles/Sudoers_romero/tasks/main.yml
ansible-playbook playbook.yml
cd
ls -l
cd RTA_Examen_20251125/
ls -l
vim Punto_D.sh 
sudo chmod +x ~/RTA_Examen_20251125/Punto_D.sh
ls -l
cd
cd UTN-FRA_SO_Examenes/
history -a
git add 202411/
git add RTA_Examen_20251125/
cd
ls -l
git add RTA_Examen_20251125/
cd UTN-FRA_SO_Examenes/
ls -l
cd
pwd
mv RTA_Examen_20251125 UTN-FRA_SO_Examenes/
ls -l
cd UTN-FRA_SO_Examenes/
history -a
git add 202411/
git add RTA_Examen_20251125/
git add ~/.bash_history
CD
cd
cd UTN-FRA_SO_Examenes/
ls -l
cd
cp ~/.bash_history .
cd UTN-FRA_SO_Examenes/
cp ~/.bash_history .
git add .bash_history
git commit -m "Solucion final: Puntos C, D y E completados y archivos de respuesta agregados."
git push origin main
git remote set-url origin https://github.com/lauromee1/UTN-FRA_SO_Examenes.git
git push origin main
git remote set-url origin https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
git push origin main
git remote set-url origin https://github.com/lauromee1/UTN-FRA_SO_Recu_2do_TP_Romero.git
