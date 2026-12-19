# Gestion des comptes utilisateur (Bash)
 
Script Bash qui permet de **verrouiller**, **déverrouiller** un compte utilisateur Linux et de **modifier son répertoire personnel**, en ligne de commande ou via un menu (texte ou graphique).
 
**Auteurs :** Aziz ben isamil, Skander Ouada
**Version :** v0.1
 
## Fonctionnalités
 
- Verrouiller un compte (`passwd -l`) et mémoriser son nom dans `liste_user_v.txt`
- Déverrouiller un compte (`passwd -u`) et le retirer de `liste_user_v.txt`
- Changer le répertoire personnel d'un utilisateur et déplacer le contenu de l'ancien (`usermod -m -d`)
- Menu textuel et menu graphique (avec `dialog`)
 
## Prérequis
 
- Linux avec Bash
- Les droits `sudo`
- Le paquet `dialog` (uniquement pour le menu graphique) :
 
```bash
sudo apt install dialog
```
 
- Un fichier `help.txt` dans le dossier d'exécution (affiché par l'option `-h`)
 
## Installation
 
```bash
git clone https://github.com/qamro/Scripting-shell-Systeme--Gestion-Des-Utilisateurs
cd Scripting-shell-Systeme--Gestion-Des-Utilisateurs
chmod +x script.sh
```
 
> Remplacez `script.sh` par le nom réel du fichier.
 
## Utilisation
 
```bash
./script.sh [option]
```
 
| Option | Description |
|--------|-------------|
| `-h` | Afficher l'aide (contenu de `help.txt`) |
| `-v` | Afficher les auteurs et la version |
| `-V` | Verrouiller un compte utilisateur |
| `-d` | Déverrouiller un compte utilisateur |
| `-M` | Modifier le répertoire personnel d'un utilisateur |
| `-m` | Lancer le menu textuel |
| `-g` | Lancer le menu graphique |
 
Sans option, le script affiche l'aide d'utilisation.
 
### Exemples
 
```bash
./script.sh -V     # verrouiller un compte (le nom est demandé)
./script.sh -m     # menu textuel
./script.sh -g     # menu graphique
```
 
## Fichiers
 
| Fichier | Rôle |
|---------|------|
| `script.sh` | Script principal |
| `help.txt` | Texte d'aide affiché avec `-h` |
| `liste_user_v.txt` | Liste des comptes verrouillés (créé automatiquement, dans le dossier courant) |
 
## Avertissements
 
- Le script modifie de vrais comptes système : testez-le d'abord sur une machine virtuelle ou avec un utilisateur de test.
- Le verrouillage par `passwd -l` bloque le mot de passe, mais pas forcément une connexion par clé SSH.
 
