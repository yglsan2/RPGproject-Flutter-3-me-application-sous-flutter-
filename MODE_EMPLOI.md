# Mode d’emploi – PNJDR

PNJDR est une application **française** pour créer et gérer des **fiches de personnages** du jeu de rôle **In Nomine Satanis / Magna Veritas (INS/MV)**, édition **v3**. Elle est conçue en priorité pour les **PNJ** (Personnages Non-Joueurs), tout en permettant aussi la création de **personnages joueurs**.

---

## 1. Présentation

- **Système** : INS/MV v3 uniquement (caractéristiques FVPAPA : Force, Volonté, Perception, Agilité, Précision, Apparence).
- **Usage** : créer des PNJ (anges, démons, humains) et des personnages joueurs, modifier les fiches, exporter en PDF/ODT/OMF/JSON, lancer des dés.
- **Langue** : interface entièrement en français.

---

## 2. Écran d’accueil

Au lancement de l’application, vous voyez :

- **En haut** : le titre **PNJDR** et trois icônes :
  - **Création de fiche pas à pas** (personnage joueur) : création guidée étape par étape.
  - **À propos** : version de l’app et licence (GPL v3, DesertYGL).
  - **Importer un personnage** : importer une fiche au format OMF ou JSON.

- **Au centre** : la liste des **personnages sauvegardés**, regroupés en :
  - **PNJ** (en premier),
  - **Personnages joueurs**.

  En cliquant sur un personnage, vous ouvrez sa **fiche détaillée**.

- **Bouton principal (flottant)** : **Créer un PNJ** — ouvre l’écran de création de PNJ.

---

## 3. Création d’un PNJ

L’écran **Création de PNJ** permet de définir un personnage non-joueur pour INS/MV v3.

1. **Type de personnage** : Ange, Démon ou Humain (détermine le camp et les supérieurs disponibles).
2. **Supérieur** : choisir un Archange (anges), un Prince démoniaque (démons) ou une orientation (humains).
3. **Archétype** : profil de base (caractéristiques, talents, pouvoirs) ou tirage aléatoire.
4. **Nom** : saisie manuelle ou génération aléatoire (origine et style).
5. **Points de caractéristiques** :
   - **PNJ amoindri** : 14 points (moins de talents et de pouvoirs).
   - **PNJ pleine puissance** : 18 points (comme un personnage joueur).
6. **Aperçu** : résumé de la fiche (type, archétype, supérieur, caractéristiques, pouvoirs).
7. **Créer le PNJ** : génère la fiche et ouvre l’écran **Détails du personnage**. Vous pouvez tout modifier ensuite sur la fiche.

**Bouton « PNJ tout aléatoire »** : génère un PNJ entièrement aléatoire (type, supérieur, archétype, nom, caractéristiques) puis ouvre la fiche.

---

## 4. Création d’un personnage joueur (fiche pas à pas)

Depuis l’accueil, cliquez sur l’icône **Création de fiche pas à pas**.

Les étapes sont les suivantes :

1. **Type** : Ange, Démon ou Humain.
2. **Supérieur** : Archange, Prince démoniaque ou orientation (selon le type).
3. **Archétype** : profil prédéfini ou tirage aléatoire.
4. **Nom** : saisie ou générateur de nom (origine, style).
5. **Récapitulatif** : vérification des choix, puis **Forger le personnage**.

Vous pouvez à tout moment utiliser **Tout aléatoire** pour générer un personnage entièrement aléatoire.

Une fois le personnage créé, vous arrivez sur la **fiche détaillée**.

---

## 5. Fiche du personnage (détails)

La fiche affiche et permet de modifier :

- **Informations** : nom, motivation, points de fatigue (PF), points de pouvoir (PP), limitation éventuelle.
- **Caractéristiques** : les 6 caractéristiques (Force, Volonté, Perception, Agilité, Précision, Apparence) avec valeurs de 1 à 6. Une bulle d’aide (icône ou survol) décrit chaque caractéristique.
- **Talents** : liste des talents avec niveau ; **Modifier** ou **Ajouter** pour en créer ou modifier.
- **Pouvoirs / Chants** : liste des pouvoirs (coût en PP, niveau, description) ; **Modifier** ou **Ajouter** pour en créer ou modifier.
- **Compétences** : liste des compétences avec niveau ; **Modifier** ou **Ajouter** pour en créer ou modifier.
- **Équipement** : liste des objets ; **Modifier** ou **Ajouter** pour en créer ou modifier.

**Actions en haut de la fiche :**

- **Sauvegarder** : enregistre les modifications dans la liste des personnages sauvegardés.
- **Exporter fiche (OMF)** : export au format PNJDR (OMF), réimportable dans l’app.
- **Exporter fiche A4 (PDF)** : génère un PDF A4 de la fiche (enregistrement ou partage).
- **Exporter fiche (ODT)** : génère un fichier ODT modifiable (LibreOffice, Word).
- **Télécharger données brutes (JSON)** : export des données pour sauvegarde ou import.
- **Lanceur de dés** : ouvre le lanceur de dés (voir ci-dessous).
- **Supprimer** : supprime le personnage après confirmation.

---

## 6. Lanceur de dés

Depuis la fiche du personnage, le **Lanceur de dés** permet de :

- Choisir le **type de jet** (caractéristique, etc.).
- Indiquer le **nombre de dés** et la **valeur de la caractéristique** (1–6).
- Ajouter un **bonus** éventuel.
- **Lancer les dés** : le résultat affiche réussite ou échec, et des messages spéciaux pour les triples 111 (intervention divine) et 666 (intervention démoniaque), selon le type du personnage (ange, démon, humain).

---

## 7. Importer un personnage

Depuis l’écran d’accueil, cliquez sur l’icône **Importer un personnage (OMF/JSON)**.

- Choisissez un fichier **OMF** (format PNJDR) ou **JSON** (données brutes).
- Si le fichier est valide, le personnage est importé et apparaît dans la liste ; vous pouvez ouvrir sa fiche et la modifier.

---

## 8. À propos

Depuis l’accueil, icône **À propos** : affiche le nom de l’application, la version et un rappel de la **licence GNU GPL v3** et de l’auteur **DesertYGL**. Le texte complet de la licence se trouve dans le fichier **LICENSE** à la racine du projet.

---

## Récapitulatif des écrans

| Écran              | Accès                    | Rôle principal                                      |
|--------------------|--------------------------|-----------------------------------------------------|
| **Accueil**        | Au lancement             | Liste des personnages, Créer un PNJ, Création fiche, Importer, À propos |
| **Création PNJ**   | Bouton « Créer un PNJ »  | Définir type, supérieur, archétype, nom, points, créer le PNJ |
| **Création joueur**| Icône « Fiche pas à pas »| Étapes 1 à 5 (type, supérieur, archétype, nom, récap) puis forger |
| **Fiche détail**   | Clic sur un personnage   | Voir/modifier la fiche, sauvegarder, exporter (PDF/ODT/OMF/JSON), dés, supprimer |
| **Lanceur de dés** | Depuis la fiche          | Lancer des jets de dés (carac, 111, 666)            |

---

*PNJDR – Application libre (GPL v3) – DesertYGL*
