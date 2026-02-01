# Empaquetage PNJDR

Scripts pour générer les **vrais** installeurs par plateforme : .deb (Debian/Ubuntu), .exe (Windows), .dmg/.app (macOS), .apk (Android), etc.

**Prérequis (développeur) :** Flutter installé et configuré.

---

## Guide d’installation (utilisateur final)

Une fois le fichier d’installation obtenu, l’utilisateur suit les étapes ci‑dessous selon sa plateforme. Toutes les méthodes installent l’application de façon propre (menu, icône, désinstallation possible).

| Plateforme | Fichier | Installation | Désinstallation |
|------------|---------|--------------|------------------|
| **Ubuntu / Debian** | `pnjdr_1.0.0_amd64.deb` | Double-clic ou : `sudo dpkg -i pnjdr_*.deb` — en cas d’erreur de dépendances : `sudo apt -f install` | `sudo apt remove pnjdr` |
| **Arch Linux** | `pnjdr-1.0.0-1-x86_64.pkg.tar.zst` | `sudo pacman -U pnjdr-*.pkg.tar.zst` | `sudo pacman -R pnjdr` |
| **Windows 10/11** | `pnjdr_1.0.0_windows_x64_setup.exe` | Double-clic → Suivant → Installer → Terminer. Lancer PNJDR depuis le menu Démarrer. | Paramètres > Applications > PNJDR > Désinstaller |
| **macOS** | `PNJDR.app` ou `PNJDR-1.0.0-macos.dmg` | Glisser PNJDR.app dans le dossier Applications. (Si .dmg : ouvrir le .dmg puis glisser l’app.) | Glisser PNJDR.app vers la Corbeille |
| **Android** | `pnjdr_1.0.0.apk` | Transférer l’APK sur l’appareil, l’ouvrir et confirmer l’installation (autoriser « Sources inconnues » si demandé). | Paramètres > Applications > PNJDR > Désinstaller |
| **iPhone / iPad** | Lien TestFlight ou fichier .ipa | Ouvrir le lien d’invitation TestFlight, ou installer le .ipa via Finder (Mac). Compte Apple requis. | Maintenir l’icône > Supprimer l’app |

---

## Génération des installeurs (développeur)

Exécuter les scripts **depuis la racine du projet** (répertoire PNJDR) :
- **Linux (.deb)** : **Pour Ubuntu/Debian (recommandé)** : `./packaging/build_deb_ubuntu.sh` (nécessite Docker ; build dans un conteneur Ubuntu → .deb compatible avec le client). Sinon : `./packaging/build_deb.sh` (sous Arch après `yay -S dpkg` ; le .deb peut ne pas fonctionner sur Ubuntu à cause de glibc/GLib).
- **Arch Linux** : `./packaging/build_arch.sh` (nécessite Arch + Flutter + makepkg)
- **Linux (tarball)** : `./packaging/build_linux_tarball.sh`
- **Android** : `./packaging/build_android.sh`
- **Windows (.exe)** : **sans machine Windows** — pousse le dépôt sur GitHub : le workflow **Build Windows .exe** (`.github/workflows/build-windows.yml`) build le .exe sur un runner Windows et le publie en **artifact** ; télécharge-le depuis l’onglet Actions. Sinon, sous Windows : lancer `packaging\build_windows_setup.bat` (nécessite [Inno Setup 6](https://jrsoftware.org/isdownload.php)).
- **macOS / iOS** : sur Mac uniquement, `./packaging/build_macos.sh` et `./packaging/build_ios.sh`

Les artefacts sont produits dans **`dist/`** à la racine du projet.

## Sorties (vrais installeurs)

| Script / fichier | Plateforme | Fichier généré | Type |
|------------------|------------|----------------|------|
| `build_deb.sh` | Ubuntu/Debian | `dist/pnjdr_1.0.0_amd64.deb` | **Installe tout** : app, menu, icône, désinstallation via apt |
| `build_arch.sh` | Arch Linux | `dist/pnjdr-1.0.0-1-x86_64.pkg.tar.zst` | **Installe tout** : app, menu, icône, désinstallation via pacman |
| `build_linux_tarball.sh` | Linux (général) | `dist/pnjdr_1.0.0_linux_x64.tar.gz` | Archive portable |
| `build_macos.sh` | macOS | `dist/PNJDR.app` + optionnel `.dmg` | **Vraie app** + image disque |
| `build_windows.sh` | Windows 10/11 | `dist/pnjdr_1.0.0_windows_x64.zip` | **Vrai .exe** : contient **pnjdr.exe** + DLL (Flutter, rien d’autre) |
| `build_windows_setup.bat` / `pnjdr.iss` | Windows | `dist/pnjdr_1.0.0_windows_x64_setup.exe` | Optionnel : *installeur* (assistant, raccourcis, désinstallateur) |
| `build_android.sh` | Android | `dist/pnjdr_1.0.0.apk` | **Vrai APK** (installation directe) |
| `build_ios.sh` | iPhone/iPad | Export .ipa via Xcode | Nécessite Mac + compte Apple Developer |

## Détails par plateforme

### Ubuntu/Debian (.deb) – installe tout pour l’utilisateur
- **`build_deb.sh`** (ou **`build_deb_ubuntu.sh`**) produit un .deb qui **installe tout le nécessaire** : application, entrée dans le menu, icône, dépendances. L’utilisateur fait `sudo dpkg -i pnjdr_1.0.6_amd64.deb` et peut lancer PNJDR depuis le menu ; désinstallation : `sudo apt remove pnjdr`.
- **Génération du .deb pour Ubuntu (version 1.0.6 et suivantes)** : pour que le .deb **fonctionne sur la machine du client** (éviter « g_once_init_enter_pointer » ou « GLIBC_ABI_DT_RELR not found »), il faut **construire le .deb dans un environnement Ubuntu**. Utilisez **`./packaging/build_deb_ubuntu.sh`** (prérequis : Docker installé sur votre machine). Le script construit l’image Docker Ubuntu, lance le build Flutter et l’empaquetage .deb dans le conteneur ; le fichier `dist/pnjdr_1.0.6_amd64.deb` est prêt à envoyer au client. Le client n’a **pas** besoin de Docker.
- **Sans Docker** : `./packaging/build_deb.sh` sous Arch (après `yay -S dpkg`) produit un .deb, mais celui-ci peut échouer au lancement sur Ubuntu (incompatibilité glibc/GLib).

### Arch Linux – installe tout pour l’utilisateur
- **`build_arch.sh`** (ou depuis `packaging/arch/` : `makepkg -sf`) produit un paquet **.pkg.tar.zst** qui **installe tout le nécessaire** : application, entrée dans le menu, icône, dépendances (gtk3, util-linux, xz). L’utilisateur fait `sudo pacman -U pnjdr-1.0.0-1-x86_64.pkg.tar.zst` et peut lancer PNJDR depuis le menu ; désinstallation : `sudo pacman -R pnjdr`.
- Nécessite : Arch Linux (ou chroot Arch), [Flutter](https://aur.archlinux.org/packages/flutter) (AUR), makepkg.

### Linux général (tarball)
- **Pour l’utilisateur** : `tar -xzf pnjdr_1.0.0_linux_x64.tar.gz` puis lancer `./pnjdr_1.0.0_linux_x64/pnjdr`. Aucune installation système ; l’app est portable.

### macOS (.dmg / .app)
- Nécessite un Mac avec Xcode. Crée un .dmg avec l’app (optionnel : outil `create-dmg` pour le .dmg).

### Windows – .exe qui installe tout pour l’utilisateur
- **Sans machine Windows (recommandé sous Arch / Linux)** : le dépôt contient un workflow **GitHub Actions** (`.github/workflows/build-windows.yml`) qui build l’installeur .exe sur un runner Windows. **Marche à suivre** : pousse le projet sur GitHub (GitHub.com ou Gitea avec Actions), ouvre l’onglet **Actions** → **Build Windows .exe** → **Run workflow** (ou le workflow se lance au push sur `main`/`master`). Une fois le job terminé, clique sur le run → **Artifacts** → télécharge **pnjdr-windows-setup** (contient le .exe). Aucune machine Windows nécessaire.
- **Sous Windows** : **`build_windows_setup.bat`** (avec [Inno Setup 6](https://jrsoftware.org/isdownload.php) installé) produit **pnjdr_1.0.0_windows_x64_setup.exe**. L’utilisateur lance ce .exe et **tout est installé** : application (pnjdr.exe + DLL), raccourci menu Démarrer, option icône bureau, désinstallateur.
- **Alternative sans installeur** : **`build_windows.sh`** (sous Linux avec Flutter, ou sous Windows) produit un zip contenant pnjdr.exe + DLL ; l’utilisateur extrait et lance pnjdr.exe.

### Android (.apk)
- `flutter build apk --release` ; le .apk est copié dans `dist/`. Vrai APK installable sur appareil ou émulateur.

### iOS (.ipa)
- Uniquement sur Mac avec Xcode et compte Apple Developer. Build puis export .ipa via Xcode (Archive > Distribute App). **Pour l’utilisateur** : TestFlight (lien d’invitation) ou installation Ad Hoc (fichier .ipa + appareil enregistré).

---

**Cohérence** : sur chaque plateforme, un seul fichier à fournir à l’utilisateur (deb, pkg.tar.zst, setup.exe, .app/.dmg, apk, TestFlight/.ipa). L’installation et la désinstallation suivent les habitudes de l’OS (apt/pacman, assistant Windows, glisser-déposer macOS, Paramètres Android/iOS).
