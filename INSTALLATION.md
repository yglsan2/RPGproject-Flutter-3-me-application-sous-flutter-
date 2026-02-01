# Mode d’emploi des installeurs PNJDR

Ce document décrit comment **installer** PNJDR sur chaque plateforme à partir du fichier fourni (`.deb`, `.pkg.tar.zst`, `.exe`, `.app`/`.dmg`, `.apk`, etc.).

---

## Ubuntu / Debian

**Fichier :** `pnjdr_1.0.6_amd64.deb` (ou version fournie)

1. Téléchargez ou récupérez le fichier `.deb`.
2. **Option A – Interface graphique :** double-cliquez sur le fichier ; le logiciel d’installation des logiciels s’ouvre. Cliquez sur **Installer**.
3. **Option B – Ligne de commande :** ouvrez un terminal dans le dossier contenant le fichier, puis exécutez :
   ```bash
   sudo dpkg -i pnjdr_1.0.6_amd64.deb
   ```
   (Adaptez le nom du fichier si la version est différente, par ex. `pnjdr_*.deb`.)
   Les dépendances manquantes sont en général installées automatiquement. Si des erreurs apparaissent, exécutez ensuite :
   ```bash
   sudo apt -f install
   ```
4. Lancez **PNJDR** depuis le menu des applications (recherche « PNJDR ») ou en tapant `pnjdr` dans un terminal.

**Désinstallation :**
- Ligne de commande : `sudo apt remove pnjdr`

---

## Arch Linux

**Fichier :** `pnjdr-1.0.0-1-x86_64.pkg.tar.zst`  
*(À utiliser : le paquet **sans** `-debug` dans le nom.)*

1. Téléchargez ou récupérez le fichier `.pkg.tar.zst` (paquet principal, pas le paquet `-debug`).
2. Ouvrez un terminal dans le dossier contenant le fichier, puis exécutez :
   ```bash
   sudo pacman -U pnjdr-1.0.0-1-x86_64.pkg.tar.zst
   ```
   (Adaptez le nom du fichier si la version est différente.)
3. Lancez **PNJDR** depuis le menu des applications ou en tapant `pnjdr` dans un terminal.

**Désinstallation :**
- `sudo pacman -R pnjdr`

---

## Windows 10 / 11

**Fichier :** `pnjdr_1.0.0_windows_x64_setup.exe`

1. Téléchargez ou récupérez le fichier `.exe`.
2. Double-cliquez sur **pnjdr_1.0.0_windows_x64_setup.exe**.
3. Si Windows affiche un avertissement de sécurité, choisissez **Exécuter** ou **Informations complémentaires** puis **Exécuter quand même**.
4. Suivez l’assistant d’installation (en français) :
   - **Suivant** pour accepter le dossier d’installation par défaut (ou modifiez-le),
   - **Suivant** pour le raccourci dans le menu Démarrer,
   - cochez **Créer une icône sur le bureau** si vous le souhaitez,
   - **Installer**, puis **Terminer**.
5. Lancer **PNJDR** : menu Démarrer → **PNJDR**, ou double-clic sur l’icône bureau si vous l’avez créée.

**Désinstallation :**
- Paramètres Windows → **Applications** → **Applications et fonctionnalités** → recherchez **PNJDR** → **Désinstaller**.

---

## macOS

**Fichier :** `PNJDR.app` ou `PNJDR-1.0.0-macos.dmg`

### Si vous avez le dossier **PNJDR.app**
1. Copiez ou déplacez **PNJDR.app** dans votre dossier **Applications** (par glisser-déposer).
2. Lancez **PNJDR** depuis le Launchpad ou le dossier Applications.  
   À la première ouverture, si macOS indique que l’application n’est pas signée : **Clic droit** sur PNJDR.app → **Ouvrir** → **Ouvrir**.

### Si vous avez un fichier **.dmg**
1. Double-cliquez sur le fichier `.dmg` pour monter le disque.
2. Une fenêtre s’ouvre avec l’icône **PNJDR**. Glissez **PNJDR** vers le dossier **Applications** (icône dans la fenêtre).
3. Démontez le disque (bouton à côté du disque ou glisser le disque vers la Corbeille).
4. Lancez **PNJDR** depuis le dossier Applications (ou le Launchpad). En cas de message de sécurité : **Clic droit** → **Ouvrir** → **Ouvrir**.

**Désinstallation :**
- Glissez **PNJDR.app** du dossier Applications vers la **Corbeille**, puis videz la Corbeille.

---

## Android

**Fichier :** `pnjdr_1.0.0.apk`

1. Transférez le fichier `.apk` sur votre appareil (courriel, cloud, câble USB, etc.).
2. Sur l’appareil, ouvrez le fichier (par exemple depuis le gestionnaire de fichiers ou les téléchargements).
3. Si Android demande d’autoriser l’installation depuis des **sources inconnues** (ou « Installer des applications inconnues »), acceptez pour le navigateur ou le gestionnaire de fichiers utilisé, puis réessayez.
4. Confirmez l’installation en appuyant sur **Installer** (ou **Ouvrir** selon la version).
5. Une fois l’installation terminée, lancez **PNJDR** depuis le tiroir d’applications.

**Désinstallation :**
- Paramètres → **Applications** (ou **Applications et notifications**) → **PNJDR** → **Désinstaller**.

---

## iPhone / iPad (iOS)

L’application n’est pas distribuée via l’App Store dans ce cadre. Deux cas possibles :

### TestFlight (lien d’invitation)
1. Le développeur vous envoie un **lien d’invitation TestFlight** par e-mail ou message.
2. Ouvrez ce lien sur votre iPhone ou iPad.
3. Installez l’app **TestFlight** depuis l’App Store si nécessaire, puis acceptez l’invitation et installez **PNJDR**.
4. Lancez **PNJDR** depuis l’écran d’accueil.

### Installation Ad Hoc (fichier .ipa)
1. Vous recevez un fichier **.ipa** et votre appareil doit être enregistré auprès du développeur.
2. Sur un **Mac** : connectez l’iPhone/iPad, ouvrez **Finder**, sélectionnez l’appareil, puis installez l’application listée (ou utilisez **Apple Configurator** si fourni).
3. Lancez **PNJDR** depuis l’écran d’accueil.

**Désinstallation :**
- Maintenez le doigt sur l’icône **PNJDR** → **Supprimer l’app** → **Supprimer**.

---

## Linux (tarball portable)

**Fichier :** `pnjdr_1.0.0_linux_x64.tar.gz`

Aucune installation système : l’application est **portable**.

1. Téléchargez ou récupérez le fichier `.tar.gz`.
2. Dans un terminal, décompressez l’archive (par exemple dans votre dossier personnel) :
   ```bash
   tar -xzf pnjdr_1.0.0_linux_x64.tar.gz
   ```
3. Lancez l’application :
   ```bash
   ./pnjdr_1.0.0_linux_x64/pnjdr
   ```
   Vous pouvez créer un raccourci manuel vers ce binaire si vous le souhaitez.

**« Désinstallation » :** supprimez le dossier `pnjdr_1.0.0_linux_x64` (et éventuellement l’archive).

---

*PNJDR – Application libre (GPL v3) – DesertYGL*
