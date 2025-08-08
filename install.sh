#!/bin/bash

APP="pdf-tools"

case "$OSTYPE" in 
  linux*)   OS="Linux" ;;
  darwin*)  OS="MacOS" ;;
  *)        echo "OS non supporté"; exit 1 ;;
esac

if [ "$OS" == "Linux" ]; then 
  DEPS=("ghostscript" "poppler-utils" "qpdf" "imagemagick" "yad")
  BASHT="bashrc"
elif [ "$OS" == "MacOS" ]; then 
  DEPS=("ghostscript" "poppler" "qpdf" "imagemagick" "yad")
  BASHT="bash_profile"
fi

echo "===================== Installation de PDF Tools ====================="

echo "Système détecté : $OS"

read -p "Quelle version de pdf-tools souhaitez vous installer ? [gui/cli] : " version

case "$version" in
  cli) VERSION="pdf-tools-cli" ;;
  gui) VERSION="pdf-tools-gui" ;;
  *)   echo "Version inconnue, installation de la version cli par défaut."
       VERSION="pdf-tools-cli" ;;
esac

echo "------- Vérification des dépendances -------"
missing_deps=()

for cmd in "${DEPS[@]}"; do 
  if ! command -v "$cmd" &> /dev/null; then
    missing_deps+=("$cmd")
  fi
done

if [ ${#missing_deps[@]} -gt 0 ]; then
  echo "Dépendances manquantes : ${missing_deps[*]}"
  echo "Installation des dépendances..."
  if [ "$OS" == "Linux" ]; then 
    sudo apt update
    sudo apt install -y "${missing_deps[@]}"
  elif ["OS" == "MaxOS" ]; then
    if ! command -v brew >/dev/null 2>&1; then
      echo "Homebrew n'est pas installé. Installation..."
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    brew install "${missing_deps[@]}"
  fi
else
  echo "Aucune dépendance manquante."
fi

echo "------- Installation de la commande $APP -------"

if [ ! -d "$HOME/.local/bin" ]; then
  echo "Création du répertoire $HOME/.local/bin..."
  mkdir -p "$HOME/.local/bin"
fi

echo "Copie de ${VERSION}.sh dans $HOME/.local/bin/$APP"
cp "${VERSION}.sh" "$HOME/.local/bin/$APP"
chmod +x "$HOME/.local/bin/$APP"

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
  echo "$HOME/.local/bin n'est pas dans le PATH. Ajout dans ~/.bashrc..."
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.$BASHT
  echo "Veuillez exécuter : source ~/.$BASHT ou redémarrer votre terminal."
fi

echo "La commande \"$APP\" est désormais disponible."
read -rp "Souhaitez-vous créer un raccourci sur le bureau ? [y/n] " raccourci

if [[ "$raccourci" == "y" ]]; then 
  echo "Création du raccourci sur le bureau..."
  ln -sf "$HOME/.local/bin/$APP" "$HOME/Bureau/pdf-tools"
  chmod +x "$HOME/Bureau/pdf-tools"
  echo "Raccourci créé à l'adresse : $HOME/Bureau/pdf-tools"
fi

echo "🎉 Installation terminée avec succès !"

