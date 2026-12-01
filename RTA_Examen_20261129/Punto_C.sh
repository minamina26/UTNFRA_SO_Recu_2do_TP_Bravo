#!/bin/bash

cd ~/UTN-FRA_SO_Examenes/202411/docker

cat << EOT > web/file/info.txt
Nombre de tu usuario: rbravo
ID de tu usuario: $(id -u rbravo)
Hash pass de tu usuario: $(sudo grep '^rbravo:' /etc/shadow | awk -F ':' '{print $2}')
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
      restart: always
      ports:
        - "81:80"
      volumes:
        - ./web/file:/usr/share/nginx/html/file
EOT

docker compose up -d
