#!/bin/bash

cd ~/UTN-FRA_SO_Examenes/202411/ansible

ansible-galaxy init 2PRecuperatorio
ansible-galaxy init Crea_Carpetas_romero
ansible-galaxy init Cambia_Propiedad_romero
ansible-galaxy init Sudoers_romero

mv Crea_Carpetas_romero roles/
mv Cambia_Propiedad_romero roles/
mv Sudoers_romero roles/
rm -r 2PRecuperatorio

vim playbook.yml

vim roles/2PRecuperatorio/tasks/main.yml
vim roles/Crea_Carpetas_romero/tasks/main.yml
vim roles/Cambia_Propiedad_romero/tasks/main.yml
vim roles/Sudoers_romero/tasks/main.yml

ansible-playbook playbook.yml
