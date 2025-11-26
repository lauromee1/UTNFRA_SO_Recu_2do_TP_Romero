#!/bin/bash

if [ $# -ne 1 ]; then
  echo "Uso: $0 <Ruta_Lista_Animales>"
  exit 1
fi

ARCHIVO=$1

if [ ! -f "$ARCHIVO" ]; then
  echo "El archivo $ARCHIVO no existe."
  exit 2
fi

mkdir -p /tmp/Animales/Agua
mkdir -p /tmp/Animales/Tierra/Mamíferos
mkdir -p /tmp/Animales/Tierra/Ovíparos

> /tmp/animales.txt

grep -v '^#' "$ARCHIVO" | while read -r linea; do
  echo "$linea" >> /tmp/animales.txt
done

cat /tmp/animales.txt

while read -r linea; do
  [ -z "$linea" ] && continue

  ANIMAL=$(echo "$linea" | awk '{print $1}')
  HABITAT=$(echo "$linea" | awk '{print $2}')

  case $HABITAT in
    TM) CARPETA="/tmp/Animales/Tierra/Mamíferos" ;;
    TO) CARPETA="/tmp/Animales/Tierra/Ovíparos" ;;
    AG) CARPETA="/tmp/Animales/Agua" ;;
    *) echo "Código desconocido: $HABITAT" ; continue ;;
  esac

  echo "$linea" > "$CARPETA/$ANIMAL.txt"

done < /tmp/animales.txt

echo "Contenido Mamíferos:"
ls /tmp/Animales/Tierra/Mamíferos
echo "Contenido Ovíparos:"
ls /tmp/Animales/Tierra/Ovíparos
echo "Contenido Agua:"
ls /tmp/Animales/Agua

echo "Contenido de Perro.txt:"
cat /tmp/Animales/Tierra/Mamíferos/Perro.txt

CARPETA_RTA="$HOME/RTA_Examen_$(date +%Y%m%d)"
mkdir -p "$CARPETA_RTA"

cp "$ARCHIVO" "$CARPETA_RTA/"
cp /tmp/animales.txt "$CARPETA_RTA/"
cp -r /tmp/Animales "$CARPETA_RTA/"
cp ~/clasif_animales.sh "$CARPETA_RTA/"

ls "$CARPETA_RTA"

echo "Estructura final de /tmp/Animales:"
tree /tmp/Animales

