exit
su - rbravo
exit
pwd
ls-la
cat/etc/passwd | grep vagrant
cat /etc/passwd | grep vagrant
ls -la
sudo useradd -c "Romina Bravo" -m -s /bin/bash rbravo
passwd rbravo
sudo passwd rbravo
sudo usermod -aG sudo rbravo
cat /etc/passwd | grep rbravo
ls -l /home
id rbravo
su - rbravo
su -rbravo
su - rbravo
exit
su - rbravo
exit
su - rbravo
su - rbravo
exit
clear
git clone https://github.com/sofiasartori/UTN-FRA_SO_Examenes.git
cat UTN-FRA_SO_Examenes/202411/script_Precondicion.sh
./UTN-FRA_SO_Examenes/202411/script_Precondicion.sh
source ~/.bashrc && history -a
ls ~
ls ~/RTA_Examen_20261128
ls ~/RTA_Examen_20261129
sudo apt update
sudo apt install wget gpg
UBUNTU_CODENAME=jammy
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367" | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" | sudo tee /etc/apt/sources.list.d/ansible.list
sudo apt update && sudo apt install ansible
ansible --version
sudo apt install -y docker.io
sudo usermod -a -G docker rbravo
docker --version
cd ~
git clone https://github.com/upszot/UTN-FRA_SO_Docker.git
cd ~
git clone https://github.com/upszot/UTN-FRA_SO_Docker.git
cd UTN-FRA_SO_Docker/ejemplo0
./01_run.sh
docker container ls
curl localhost:80
docker logs f8e
docker stop f8e
docker container ls
cd ~
ls
ansible --version
cd ~
tree RTA_Examen_*
cd ~
ssh-keygen
ls -la
ssh-keygen
cd ~/.ssh
ls -la
cat id_rsa.pub
cd ~
ssh -T git@github.com
cd ~
git clone git@github.com:minamina26/UTNFRA_SO_Recu_2do_TP_Bravo.git
git config --global user.name "Romina Bravo"
git config --global user.email "tu-email-de-github"
ls
history -a
exit
sudo su - rbravo
history -a
exit
pwd
sudo apt update
sudo apt install git tree
git --version
tree --version
git clone https://github.com/sofiasartori/UTNFRA_SO_Examenes.git
ls
cd UTNFRA_SO_Examenes
ls
cd 202411
ls
git config --global user.email "rominabravo2do2da@gmail.com"
git config --global user. email
git congig --global user.email
git config --global user.email
git config --global user.name
exit
sudo journalctl -k | grep -i attached
sudo fdisk -l
cat ~/RTA_Examen_20261129/Punto_A.sh
sudo apt install -y lvm2
sudo fdisk /dev/sdc
sudo fdisk /dev/sdd
lsblk
sudo wipefs -a /dev/sdc1
sudo pvcreate /dev/sdc1
sudo vgcreate vg_datos /dev/sdc1
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos
sudo pvs
sudo vgs
sudo lvs
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_docker
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_multimedia
sudo mkdir -p /Multimedia
sudo mount /dev/mapper/vg_datos-lv_docker /var/lib/docker
sudo mount /dev/mapper/vg_datos-lv_multimedia /Multimedia
df -h /var/lib/docker /Multimedia
sudo mkswap /dev/sdd1
sudo swapon /dev/sdd1
swapon --show
free -h
sudo systemctl restart docker
sudo systemctl status docker
df -h /var/lib/docker /Multimedia
swapon --show
nano ~/RTA_Examen_20261129/Punto_A.sh
head -3 ~/RTA_Examen_20261129/Punto_A.sh
tail -3 ~/RTA_Examen_20261129/Punto_A.sh
cat ~/RTA_Examen_20261129/Punto_A.sh
bash -n ~/RTA_Examen_20261129/Punto_A.sh
ls ~/UTN-FRA_SO_Examenes/202411/_checks
cat ~/UTN-FRA_SO_Examenes/202411/_checks/check_A.sh
bash ~/UTN-FRA_SO_Examenes/202411/_checks/check_A.sh
cat /etc/fstab
sudo fdisk -l /dev/sdd
sudo systemctl status docker
al2 systemd[1]: Started Docker Application Container Engine.
rbravo@Parcial2:~$
cat ~/RTA_Examen_*/Punto_A.sh
sudo su -
cat /etc/fstab
sudo mount -a
cat << 'EOF' >> ~/RTA_Examen_*/Punto_A.sh
cat <<FIN >> /etc/fstab
/dev/mapper/vg_datos-lv_docker /var/lib/docker ext4 defaults 0 0
/dev/mapper/vg_datos-lv_multimedia /Multimedia ext4 defaults 0 0
UUID=8e360794-2289-49ab-81e7-81a94914b3c6 none swap sw 0 0
FIN
EOF

tail -8 ~/RTA_Examen_*/Punto_A.sh
vagrant reloas
vagrant reload
vagrant ssh
df -h
swapon -s
sudo systemctl status docker
history -a
exit
su - rbravo
exit
cat << 'EOF' > ~/RTA_Examen_20261129/Punto_A.sh
cat << 'EOF' > ~/RTA_Examen_20261129/Punto_A.sh
c
#!/bin/bash
# Punto A - Particion-LVM

df -h
swapon -s
sudo systemctl status docker
cd ~
ls UTN-FRA_SO_Examenes/202411/bash_script
cat UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
sudo su -
bravo_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt
cat /tmp/animales.txt
tree /tmp/Animales
cd ~/RTA_Examen_*
mkdir -p tmp
cp /usr/local/bin/bravo_clasif_animales.sh .
cp /tmp/animales.txt tmp/
cp -r /tmp/Animales tmp/
tree .
cd ~
cat ~/RTA_Examen_*/Punto_B.sh
cat << 'FIN' > ~/RTA_Examen_20261129/Punto_B.sh
#!/bin/bash

# Punto B

# Paso a root para escribir en /usr/local/bin
sudo su -

# Creo el script
cat << 'EOF' > /usr/local/bin/bravo_clasif_animales.sh
#!/bin/bash
# Uso: bravo_clasif_animales.sh <Path_Repo>/202411/bash_script/Lista_Animales.txt
LISTA=$1

mkdir -p /tmp/Animales/{Agua,Tierra/{Mamiferos,Oviparos}}
> /tmp/animales.txt

grep -v -E '^#|^$' $LISTA | while read ANIMAL HABITAT
do
  LINEA="$(date +%Y%m%d) - Animal: $ANIMAL - Habitat: $HABITAT"
  echo "$LINEA" >> /tmp/animales.txt
  case $HABITAT in
    TM) echo "$LINEA" > /tmp/Animales/Tierra/Mamiferos/$ANIMAL.txt ;;
    TO) echo "$LINEA" > /tmp/Animales/Tierra/Oviparos/$ANIMAL.txt ;;
    AG) echo "$LINEA" > /tmp/Animales/Agua/$ANIMAL.txt ;;
    *) echo "Habitat desconocido: $HABITAT" ;;
  esac
done
EOF

# permiso de ejecucion
chmod +x /usr/local/bin/bravo_clasif_animales.sh

# Vuelvo al usuario
exit

# ejecuto con la lista de animales
bravo_clasif_animales.sh ~/UTN-FRA_SO_Examenes/202411/bash_script/Lista_Animales.txt

# Verifico
cat /tmp/animales.txt
tree /tmp/Animales

# Copiar a la carpeta RTA_Examen
cd ~/RTA_Examen_20261129
mkdir -p tmp
cp /usr/local/bin/bravo_clasif_animales.sh .
cp /tmp/animales.txt tmp/
cp -r /tmp/Animales tmp/
cd ~
FIN

cat ~/RTA_Examen_20261129/Punto_B.sh
bash -n ~/RTA_Examen_20261129/Punto_B.sh
cat ~/UTN-FRA_SO_Examenes/202411/_checks/check_B.sh
bash ~/UTN-FRA_SO_Examenes/202411/_checks/check_A.sh
exit
df -h /var/lib/docker /Multimedia
swapon --show
cat ~/RTA_Examen_20261129/Punto_A.sh
sudo vgs
sudo lvs
tail -5 /etc/fstab
grep lvcreate ~/RTA_Examen_20261129/Punto_A.sh
grep vgcreate ~/RTA_Examen_20261129/Punto_A.sh
ls -l /usr/local/bin/bravo_clasif_animales.sh
cat /usr/local/bin/bravo_clasif_animales.sh
tree /tmp/Animales
cat /tmp/animales.txt
tree ~/RTA_Examen_*
cd ~/UTN-FRA_SO_Examenes/202411/docker
ls -l
tree
cat docker-compose.yml
cat web/index.html
<li> Romina Bravo</li> 
vim web/index.html
cat web/index.html
cat << EOF > web/file/info.txt
Nombre de tu usuario: rbravo
ID de tu usuario: $(id -u rbravo)
Hash pass de tu usuario: $(sudo grep rbravo /etc/shadow | awk -F ':' '{print $2}
EOF

cat << EOF > web/file/info.txt
Nombre de tu usuario: rbravo
ID de tu usuario: $(id -u rbravo)
Hash pass de tu usuario: $(sudo grep rbravo /etc/shadow | awk -F ':' '{print $2}
EOF

cat << EOF > web/file/info.txt
Nombre de tu usuario: rbravo
ID de tu usuario: $(id -u rbravo)
Hash pass de tu usuario: $(sudo grep rbravo /etc/shadow | awk -F ':' '{print $2}')
EOF

cat web/file/info.txt
cat << EOF > dockerfile
FROM nginx
COPY web /usr/share/nginx/html
EOF

docker login
docker build -f dockerfile -t <tu-usuario-dockerhub>/web2-bravo:latest .
docker push <tu-usuario-dockerhub>/web2-bravo:latest
docker build -f dockerfile -t romina/web2-bravo:latest .
docker push romina/web2-bravo:latest
cat << EOF > docker-compose.yml
version: '3'

services:
    web:
      image: romina/web2-bravo:latest
      ports:
        - "81:80"
      volumes:
        - ./web/file:/usr/share/nginx/html/file
EOF

docker compose up -d
docker login
cd ~/UTN-FRA_SO_Examenes/202411/docker
docker login
docker push romina/web2-bravo:latest
cat << EOF > docker-compose.yml
version: '3'

services:
    web:
      image: romina/web2-bravo:latest
      ports:
        - "81:80"
      volumes:
        - ./web/file:/usr/share/nginx/html/file
EOF

docker compose up -d
docker compose ps
curl localhost:81
curl localhost:81/file/info.txt
docker info | grep Username
docker build -f dockerfile -t <rominab>/web2-bravo:latest .
docker push <rominab>/web2-bravo:latest
docker build -f dockerfile -t rominab/web2-bravo:latest .
docker push rominab/web2-bravo:latest
cat << EOF > docker-compose.yml
version: '3'

services:
    web:
      image: rominab/web2-bravo:latest
      ports:
        - "81:80"
      volumes:
        - ./web/file:/usr/share/nginx/html/file
EOF

docker-compose up -d
docker-compose ps
curl localhost:81
curl localhost:81/file/info.txt
sudo apt update && sudo apt install -y docker-compose
docker-compose up -d
docker-compose ps
curl localhost:81
curl localhost:81/file/info.txt
docker login
ls -l ~/RTA_Examen_*/Punto_C.sh
cat ~/RTA_Examen_*/Punto_C.sh
cat << 'EOF' > ~/RTA_Examen_20261129/Punto_C.sh
#!/bin/bash

cd ~/UTN-FRA_SO_Examenes/202411/docker

cat << EOT > web/file/info.txt
Nombre de tu usuario: rbravo
ID de tu usuario: $(id -u rbravo)
Hash pass de tu usuario: $(sudo grep rbravo /etc/shadow | awk -F ':' '{print $2}')
EOT

cat << EOT > dockerfile
FROM nginx
COPY web /usr/share/nginx/html
EOT

docker build -f dockerfile -t rominab/web2-bravo:latest .
docker push rominab/web2-bravo:latest

cat << EOT > docker-compose.yml
version: '3'

services:
    web:
      image: rominab/web2-bravo:latest
      ports:
        - "81:80"
      volumes:
        - ./web/file:/usr/share/nginx/html/file
EOT

docker-compose up -d
EOF

chmod +x ~/RTA_Examen_20261129/Punto_C.sh
ls -l ~/RTA_Examen_20261129/Punto_C.sh
cat ~/RTA_Examen_20261129/Punto_C.sh
[200~ls -lh ~/RTA_Examen_20261129/Punto_C.sh
cat ~/RTA_Examen_20261129/Punto_C.sh
ls -lh ~/RTA_Examen_20261129/Punto_C.sh
cat ~/RTA_Examen_20261129/Punto_C.sh
cd ~/UTN-FRA_SO_Examenes/202411/docker
ls -la
cat web/file/info.txt
cat docker-compose.yml
docker ps
curl -I localhost:81
cd ~/UTN-FRA_SO_Examenes/202411/ansible
tree
cat README.md playbook.yml inventory/hosts roles/2PRecuperatorio/tasks/main.yml roles/2PRecuperatorio/vars/main.yml roles/2PRecuperatorio/defaults/main.yml
cat inventory/group_vars/* inventory/host_vars/* ansible.cfg
ls -lh ~/RTA_Examen_20261129/Punto_C.sh
docker ps
cd ~/UTN-FRA_SO_Examenes/202411/docker
docker-compose up -d
docker ps
cd ~/UTN-FRA_SO_Examenes/202411/ansible
ls -la roles/
cat playbook.yml
cd ~/UTN-FRA_SO_Examenes/202411/docker
docker-compose up -d
docker ps
cd ~/UTN-FRA_SO_Examenes/202411/ansible
ls -la roles/
cat playbook.yml
ssh-keygen -t rsa -b 2048 -N "" -f ~/.ssh/id_rsa
cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
cat << 'EOF' | sudo tee /etc/sudoers.d/rbravo
rbravo ALL=(ALL) NOPASSWD: ALL
EOF

sudo chmod 440 /etc/sudoers.d/rbravo
cd ~/UTN-FRA_SO_Examenes/202411/ansible/roles
ansible-galaxy role init Crea_Carpetas_Bravo
ansible-galaxy role init Cambia_Propiedad_Bravo
ansible-galaxy role init Sudoers_Bravo
cd ~/UTN-FRA_SO_Examenes/202411/ansible
cat << 'EOF' > roles/2PRecuperatorio/tasks/main.yml
---
- name: "Rol: 2PRecuperatorio"
  debug:
    msg: "Inicio de tareas dentro del Rol: 2PRecuperatorio"

- name: "Crear grupos GProfesores y GAlumnos"
  become: yes
  ansible.builtin.group:
    name: "{{ item }}"
    state: present
  with_items:
    - GProfesores
    - GAlumnos

- name: "Crear usuario Profesor en grupo GProfesores"
  become: yes
  ansible.builtin.user:
    name: Profesor
    groups: GProfesores
    append: yes
    create_home: yes

- name: "Crear usuario alumno en grupo GAlumnos"
  become: yes
  ansible.builtin.user:
    name: alumno
    groups: GAlumnos
    append: yes
    create_home: yes
EOF

cat << 'EOF' > roles/Crea_Carpetas_Bravo/tasks/main.yml
---
- name: "Crear carpetas /UTN/Alumno y /UTN/Profesor"
  become: yes
  ansible.builtin.file:
    path: "{{ item }}"
    state: directory
    mode: '0755'
  with_items:
    - /UTN/Alumno
    - /UTN/Profesor
EOF

cat << 'EOF' > roles/Cambia_Propiedad_Bravo/tasks/main.yml
---
- name: "Cambiar propietario de /UTN/Alumno a alumno"
  become: yes
  ansible.builtin.file:
    path: /UTN/Alumno
    owner: alumno
    group: GAlumnos
    state: directory

- name: "Cambiar propietario de /UTN/Profesor a Profesor"
  become: yes
  ansible.builtin.file:
    path: /UTN/Profesor
    owner: Profesor
    group: GProfesores
    state: directory
EOF

cat << 'EOF' > roles/Sudoers_Bravo/tasks/main.yml
---
- name: "Permitir al grupo GProfesores ejecutar sudo sin clave"
  become: yes
  ansible.builtin.lineinfile:
    path: /etc/sudoers.d/GProfesores
    line: '%GProfesores ALL=(ALL) NOPASSWD: ALL'
    create: yes
    mode: '0440'
    validate: 'visudo -cf %s'
EOF

cat << 'EOF' > playbook.yml
---
- hosts: all

  tasks:
    - include_role:
        name: 2PRecuperatorio

    - include_role:
        name: Crea_Carpetas_Bravo

    - include_role:
        name: Cambia_Propiedad_Bravo

    - include_role:
        name: Sudoers_Bravo

    - name: "Otra tarea"
      debug:
        msg: "Despues de la ejecucion de los roles"
EOF

ansible-playbook -i inventory/hosts playbook.yml
id Profesor
id alumno
ls -ld /UTN /UTN/Alumno /UTN/Profesor
sudo cat /etc/sudoers.d/GProfesores
cat << 'EOF' > ~/RTA_Examen_20261129/Punto_D.sh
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
EOF

chmod +x ~/RTA_Examen_20261129/Punto_D.sh
history -a
ls -la ~
ls -la ~/RTA_Examen_20261129
sudo tail -n 30 /home/vagrant/.bash_history
tail -n 30 ~/.bash_history
cd ~/UTNFRA_SO_Recu_2do_TP_Bravo
cp -r ~/UTN-FRA_SO_Examenes/202411 .
cp -r ~/RTA_Examen_20261129 .
history -a
