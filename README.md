# 📄 PDF Tools

**PDF Tools** est un utilitaire simple et pratique pour manipuler des fichiers PDF, disponible en version ligne de commande (**CLI**) ou avec une interface graphique (**GUI**) via `yad`.

---

## 🚀 Installation

### Prérequis
- Système Linux ou macOS
- `bash` (installé par défaut)
- Les dépendances suivantes (installées automatiquement via le script) :
  - `ghostscript`
  - `poppler-utils` (Linux) / `poppler` (macOS)
  - `qpdf`
  - `imagemagick`
  - `yad`

### Installation automatique

1. Clonez le dépôt ou copiez les fichiers sur votre machine.
2. Rendez le script d’installation exécutable :
    ```bash
    chmod +x install.sh
    ```
3. Lancez-le :
    ```bash
    ./install.sh
    ```

L’installateur détecte votre système, installe les dépendances manquantes via `apt` (Linux) ou `brew` (macOS), copie le script choisi (`pdf-tools-cli.sh` ou `pdf-tools-gui.sh`) dans `~/.local/bin/pdf-tools`, ajoute ce dossier au PATH si nécessaire, et vous propose de créer un raccourci sur le bureau.

---

## 📋 Utilisation

Lancez la commande depuis un terminal :
```bash
pdf-tools

