#!/bin/bash

function merge_files () {
  local retour=$(yad --form \
    --title="Fusionner des PDF" \
    --field="Fichiers à fusionner: ":MFL \
    --field="Fichier de sortie : ":CE)

  local files_str=$(echo "$retour" | cut -d"|" -f1)
  local output=$(echo "$retour" | cut -d"|" -f2)

  local files=()
  IFS="!" read -r -a files <<< "$files_str"

  pdfunite "${files[@]}" "$output"
  yad --info --text="Fusion terminée !"
}

function extract_pages () {
  local retour=$(yad --form \
    --title="Extraire des pages" \
    --field="Fichier d'extraction : ":FL \
    --field="Pages à extraire [ex: 1-3,6] : ":CE \
    --field="Fichier de sortie : ":CE)

  local file=$(echo "$retour" | cut -d"|" -f1)
  local pages=$(echo "$retour" | cut -d"|" -f2)
  local new_file=$(echo "$retour" | cut -d"|" -f3)

  qpdf "$file" --pages . $pages -- "$new_file"
  yad --info --text="Extraction terminée !"
}

function compress_pdf(){
  local retour=$(yad --form \
    --title="Compresser des PDF" \
    --field="Fichiers à compresser : ":MFL)

  local files=()
  IFS="!" read -r -a files <<< "$retour"

  for file in "${files[@]}"; do
    [ ! -f "$file" ] && echo "Fichier introuvable : ${file}" && continue
    local output="${file%.pdf}_compressed.pdf"
    gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/ebook -dNOPAUSE -dQUIET -dBATCH \
       -sOutputFile="$output" "$file"
  done
  yad --info --text="Compression terminée !"
}

convert_img_to_pdf() {
  local retour=$(yad --form \
    --title="IMG -> PDF"\
    --field="Nom des images : ":MFL)

  local files=()
  IFS="!" read -r -a files <<< "$retour"
  
  for img in "${files[@]}"; do
    [ ! -f "$img" ] && yad --info --text="Image introuvable : $img" && continue
    local output="${img%.*}.pdf"
    convert "$img" "$output"
  done
  yad --info --text="Conversion terminée"
}

while : 
do 
  
  outils=$(yad --title="Outils PDF" \
        --width=300 --height=200 \
        --list \
        --no-headers \
        --column="Option" \
        --column="Description" \
        "1" "Fusionner PDF" \
        "2" "Extraire Pages" \
        "3" "Compresser PDF" \
        "4" "Image → PDF")

  if [ $? -ne 0 ]; then
      exit 0
  fi

  outil=$(echo "$outils" | cut -d'|' -f1)

  echo "${outil}"

  case "$outil" in
    1) merge_files ;;
    2) extract_pages ;; 
    3) compress_pdf ;;
    4) convert_img_to_pdf ;; 
  esac
done

