# PNJDR 1.0.6 – Instructions

## Pour toi (développeur) : construire le .deb à envoyer au client

Le .deb **doit être construit dans un environnement Ubuntu** (Docker) pour qu’il fonctionne sur la machine du client (évite les erreurs glibc/GLib).

### Prérequis
- **Docker** installé sur ta machine (Arch, ou autre).
- Le projet PNJDR à jour (version 1.0.6 dans `pubspec.yaml`).

### Étapes

1. Ouvre un terminal à la **racine du projet** (dossier PNJDR).

2. Lance le build du .deb dans Docker Ubuntu :
   ```bash
   ./packaging/build_deb_ubuntu.sh
   ```

3. La première fois, l’image Docker et Flutter sont téléchargés (quelques minutes). Ensuite, le .deb est généré.

4. Le fichier créé est :
   ```text
   dist/pnjdr_1.0.6_amd64.deb
   ```

5. Envoie **uniquement ce fichier** au client (par courriel, lien, etc.). Le client n’a **pas** besoin d’installer Docker ni rien d’autre.

---

## Pour le client (Ubuntu / Debian) : installer et lancer PNJDR

Le client reçoit le fichier **`pnjdr_1.0.6_amd64.deb`** et n’a rien d’autre à installer.

### Installation

**Option A – Interface graphique**  
Double-cliquer sur le fichier `.deb` → le logiciel d’installation s’ouvre → cliquer sur **Installer**.

**Option B – Ligne de commande**  
Ouvrir un terminal dans le dossier où se trouve le fichier, puis :

```bash
sudo dpkg -i pnjdr_1.0.6_amd64.deb
```

Si un message indique des dépendances manquantes, exécuter ensuite :

```bash
sudo apt -f install
```

### Lancer PNJDR

- Depuis le **menu des applications** : rechercher « PNJDR » et cliquer.
- Ou dans un terminal : `pnjdr`

### Désinstallation

```bash
sudo apt remove pnjdr
```

---

*PNJDR 1.0.6 – Application libre (GPL v3) – DesertYGL*
