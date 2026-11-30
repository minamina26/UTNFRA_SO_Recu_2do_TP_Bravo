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
