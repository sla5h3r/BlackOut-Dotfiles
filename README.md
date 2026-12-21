# BlackOut Dotfiles  ·  / / NOIR

Hyprland pour NixOS · AZERTY français · JetBrains Mono

![Fond NOIR](config/hypr/noir.png)

Le fond traverse les panneaux de Kitty grâce à une opacité de 65 % et au flou de Hyprland. Les couleurs ANSI sont en niveaux de gris. Les applications graphiques gardent leurs propres couleurs.

## Installation

Pour une configuration NixOS classique avec un écran de connexion déjà installé. Cible Hyprland avec la syntaxe hyprland.conf et le chemin standard ~/.config. Aucun Home Manager requis.

### 1. Télécharger le dépôt

Depuis un dossier où tu peux écrire, avec Git installé, lance

```sh
git clone https://github.com/sla5h3r/BlackOut-Dotfiles.git
cd BlackOut-Dotfiles
sudo mkdir /etc/nixos/blackout && sudo cp -R default.nix install.sh config /etc/nixos/blackout/
```

Si le dossier existe déjà, vérifie son contenu avant de le remplacer.

### 2. Activer le module

Dans `/etc/nixos/configuration.nix`, ajoute `./blackout` aux imports existants. Garde tes autres modules. Exemple minimal

```nix
imports = [ ./hardware-configuration.nix ./blackout ];
```

### 3. Installer le thème

Si Home Manager gère déjà ces dossiers, désactive d’abord les déclarations en conflit. La deuxième commande sauvegarde puis remplace les six dossiers de configuration indiqués en fin de page. Lance-la sans sudo.

```sh
sudo nixos-rebuild switch
noir-install
```

Déconnecte-toi, sélectionne **Hyprland** sur l’écran de connexion et ouvre la grille avec **Super + R**.

Avec une flake suivie par Git, ajoute aussi le dossier blackout à l’index Git avant la reconstruction et utilise ta commande de reconstruction habituelle.

## Raccourcis

**Super** est la touche Windows. **Maj** correspond à Shift.

| Touches | Action |
| --- | --- |
| Super + Entrée | Ouvrir un terminal Kitty |
| Super + D | Ouvrir le lanceur Wofi. Tape le nom d’une application, puis Entrée pour la lancer ou Échap pour annuler |
| Super + R | Ouvrir une nouvelle grille Kitty avec Fastfetch et un shell, une pluie ASCII, btop et une horloge |
| Super + V | Afficher le spectre audio Cava pendant la lecture de musique |
| Super + Q | Fermer la fenêtre active, y compris toute la grille si elle est sélectionnée |
| Super + F | Activer ou quitter le plein écran |
| Super + Espace | Basculer entre fenêtre flottante et mosaïque |
| Super + 1 à 9 | Afficher le bureau correspondant |
| Super + Maj + 1 à 9 | Envoyer la fenêtre active sur ce bureau et la suivre |
| Super + clic gauche maintenu | Déplacer la fenêtre en faisant glisser la souris |
| Super + clic droit maintenu | Redimensionner la fenêtre en faisant glisser la souris |
| Super + Maj + Échap | Quitter Hyprland et fermer la session. Enregistre ton travail avant |

Sur un AZERTY français, utilise les positions physiques de la rangée au-dessus des lettres. Le pavé numérique ne déclenche pas ces raccourcis.

| Bureau | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Touche | & | é | " | ' | ( | - | è | _ | ç |

### Audio

| Touche multimédia seule | Action |
| --- | --- |
| Volume + | Monter de 5 points, jusqu’à 100 % |
| Volume − | Baisser de 5 points |
| Muet | Couper ou rétablir le son |
| Lecture / pause | Suspendre ou reprendre la lecture du lecteur compatible MPRIS |

Le volume utilise WirePlumber. Sur certains portables, maintiens aussi Fn.

### Grille Kitty

| Touches | Action |
| --- | --- |
| Ctrl + Maj + ← | Sélectionner le panneau de gauche |
| Ctrl + Maj + → | Sélectionner le panneau de droite |
| Ctrl + Maj + ↑ | Sélectionner le panneau du haut |
| Ctrl + Maj + ↓ | Sélectionner le panneau du bas |
| Ctrl + Maj + W | Fermer seulement le panneau actif |

Dans Waybar, clique sur NOIR pour ouvrir le lanceur ou sur un numéro pour changer de bureau.

## Personnalisation et restauration

L’installation déplace les dossiers hypr, kitty, waybar, wofi, cava et btop existants dans le dossier unique affiché sous `~/.local/state/noir.*`. Si Home Manager les gère, désactive d’abord les déclarations en conflit. Pour revenir en arrière, déplace les six dossiers installés ailleurs puis remets les dossiers sauvegardés dans `~/.config`. Retire l’import et reconstruis NixOS pour retirer le module.

Modifie `~/.config/kitty/kitty.conf` pour ajuster `background_opacity` et relance Kitty. Dans `~/.config/hypr/hyprland.conf`, règle le flou avec `size` et `passes`, ou remplace `kb_layout = fr` par `kb_layout = us` pour un clavier américain. Lance `hyprctl configerrors` dans Hyprland pour vérifier les réglages.
