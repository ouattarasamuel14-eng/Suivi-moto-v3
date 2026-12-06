# 🏍️ Suivi Moto

Application Android pour suivre les entrées et les dépenses d'une ou plusieurs motos mises en location pour des livraisons (versements journaliers en FCFA).

Design : fond beige, onglets bleu ciel, textes noirs. Logo « SM » noir sur fond beige.

## Fonctions

- **Accueil** : bénéfice net, total reçu, total dépensé, objectif de la semaine, rentabilité de la moto, réserve pour les pannes, alertes.
- **Livreur** : dette cumulée, calendrier des 28 derniers jours (payé, impayé, repos, panne), informations du livreur.
- **Opérations** : ajout, modification et suppression des entrées et dépenses, avec catégorie et mode de paiement (Espèces, Wave, Orange Money, MTN Money, Moov Money).
- **Entretien** : vidange, assurance, visite technique, vignette, avec rappels.
- **Bilan** : 6 derniers mois, dépenses par catégorie.
- **Réglages** : plusieurs motos, prix d'achat, versement par jour, code secret.

## Sauvegarde

- **☁️ Sauvegarder en ligne** : crée un fichier `.json` et ouvre le menu de partage (Google Drive, WhatsApp, Gmail, Keep…). L'envoi n'est autorisé qu'en **Wi-Fi**.
- **Rappel** : un message s'affiche sur l'accueil si la dernière sauvegarde date de 7 jours ou plus.
- **Restaurer** : choisir le fichier de sauvegarde, ou coller le texte copié avec « Copier le texte ».
- **CSV (Excel)** : export des opérations.

Les données sont enregistrées sur le téléphone. Si l'application est désinstallée sans sauvegarde, elles sont perdues.

## Fichiers du dépôt

| Fichier | Rôle |
| --- | --- |
| `pubspec.yaml` | Configuration Flutter : nom, paquets, logo |
| `lib/main.dart` | Code Flutter : affiche l'application et gère le partage en Wi-Fi |
| `index.html` | L'application (pages, couleurs, calculs) |
| `icon.png` | Logo complet, 1024 x 1024 px, fond beige |
| `icon_fg.png` | Logo sur fond transparent pour l'icône adaptative Android |
| `.github/workflows/build-apk.yml` | Compilation automatique de l'APK (crée aussi le dossier `android`) |
| `README.md` | Cette page |

## Compiler l'APK

1. Envoyer les fichiers ci-dessus dans le dépôt.
2. Ouvrir l'onglet **Actions** : la compilation démarre à chaque modification (ou avec **Run workflow**).
3. Quand elle est verte, télécharger **suivi-moto-apk** dans la section **Artifacts**.
4. Extraire le `.zip` et installer l'APK sur le téléphone.

## Modifier l'application

- Couleurs et design : début du fichier `index.html`, dans la zone `:root{...}`.
- Logo : remplacer `icon.png` et `icon_fg.png` (mêmes noms, 1024 x 1024 px).
- Nom affiché sur le téléphone : ligne `android:label` du fichier `.github/workflows/build-apk.yml`.
