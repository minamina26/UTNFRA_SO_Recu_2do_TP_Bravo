#!/bin/bash

cd ~/UTN-FRA_SO_Examenes/202411/ansible

ssh-keygen -t rsa -b 2048 -N "" -f ~/.ssh/id_rsa
cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys

cat << EOT | sudo tee /etc/sudoers.d/rbravo
rbravo ALL=(ALL) NOPASSWD: ALL
EOT
sudo chmod 440 /etc/sudoers.d/rbravo

cd ~/UTN-FRA_SO_Examenes/202411/ansible/roles
ansible-galaxy role init Crea_Carpetas_Bravo
ansible-galaxy role init Cambia_Propiedad_Bravo
ansible-galaxy role init Sudoers_Bravo

cd ~/UTN-FRA_SO_Examenes/202411/ansible
ansible-playbook -i inventory/hosts playbook.yml
