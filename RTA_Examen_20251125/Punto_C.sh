#!/bin/bash

cd ~/UTN-FRA_SO_Examenes/202411/docker

USUARIO_ID=$(id -u)
USUARIO_HASH=$(sudo grep lr /etc/shadow | awk -F: '{print $2}')

vim web/index.html
echo "Nombre de tu usuario: lr" > web/file/info.txt
echo "ID de tu usuario: $USUARIO_ID" >> web/file/info.txt
echo "Hash pass de tu usuario: $USUARIO_HASH" >> web/file/info.txt

vim web/file/info.txt

vim Dockerfile

sudo mkdir -p /var/lib/docker/tmp
sudo mkdir -p /var/lib/docker/buildkit/containerd-overlayfs/cachemounts
sudo systemctl restart docker

sudo docker build -t lautaroromero/web2-romero:latest .

sudo docker login -u lautaroromero
sudo docker push lautaroromero/web2-romero:latest

vim docker-compose.yml

sudo systemctl restart docker
sudo docker compose up -d

curl localhost:81
sudo docker exec web2_container cat /usr/share/nginx/html/file/info.txt

sudo docker compose down
