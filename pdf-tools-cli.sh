#!/bin/bash

function merge_files () {
  local files=()
  read -p "Entrez les noms des fichiers PDF à fusionner: " -a files
  local output
  read -p "Entrez le nom du fichier de sortie : " output

  if [[ ${files[0]} == *.pdf ]]; then
    files=( *.pdf )
  fi

  for file in "${files[@]}"; do
    if [ ! -f "$file" ]; then
      echo "Erreur : $file introuvable."
      return 
    fi
  done

  pdfunite "${files[@]}" "$output"
  echo "Fusion terminée !"
}

function extract_pages () {
  local file pages new_file
  read -p "Entrez le nom du pdf à extraire des pages : " -a file
  [ ! -f "$file" ] && echo "Fichier introuvable." && return
  read -p "Entrez les pages à extraire; [ex : 1-3,7,8] : " pages
  read -p "Nom du fichier de sortie : " new_file
  qpdf "$file" --pages . $pages -- "$new_file"
  echo "Extraction terminée !"
}

function compress_pdf(){
  local files=()
  read -p "Entrez le(s) fichier(s) à compresser : " -a files
  for file in "${files[@]}"; do
    [ ! -f "$file" ] && echo "Fichier introuvable : ${file}" && continue
    local output="${file%.pdf}_compressed.pdf"
    gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/ebook -dNOPAUSE -dQUIET -dBATCH \
       -sOutputFile="$output" "$file"
  done
  echo "Compression terminée !"
}

convert_img_to_pdf() {
  local files=()
  read -p "Entrez le(s) nom(s) d'image(s) à convertir : " -a files
  for img in "${files[@]}"; do
    [ ! -f "$img" ] && echo "Image introuvable : $img" && continue
    local output="${img%.*}.pdf"
    convert "$img" "$output"
    echo "Conversion terminée : $output"
  done
}

while : 
do
  echo "========================"
  echo "Outils de gestion de PDF"
  echo "========================"

  echo ""

  echo "1. Fusionner plusieurs pdf"
  echo "2. Extraire page(s) d'un pdf"
  echo "3. Compresser un/des pdf(s)"
  echo "4. Convertir image(s) en pdf(s)"
  echo "5. Quitter"

  echo ""

  read -p "Choix d'outils [1-5] : " outils

  case "$outils" in
    1) merge_files ;;
    2) extract_pages ;; 
    3) compress_pdf ;;
    4) convert_img_to_pdf ;;
    5) break ;;
    *) echo "Option invalide" ;;
  esac

  echo ""

done

