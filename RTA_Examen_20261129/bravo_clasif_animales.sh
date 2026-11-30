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
