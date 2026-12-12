# FallDownPunk

Shooter spatial 2D fait avec **Godot 4**. Tu pilotes Yuzo, tu esquives et détruis les astéroïdes et les vaisseaux ennemis, tu ramasses des bonus, et un boss arrive au niveau 1.

## Ouvrir le projet

1. Ouvre Godot 4.
2. Importe le dossier du projet (le fichier `project.godot`).
3. La scène de départ est `scene/Main/Level/uie.tscn` (l'écran d'accueil).

## Comment le projet est rangé

La règle est simple : **une scène va dans `scene/`, son script va dans `Script/`, dans un dossier du même nom.**
Par exemple, la scène `scene/Ennemie/Shooter/shooter.tscn` a son script dans `Script/Ennemie/Shooter/shooter.gd`.

```
Script/
├── Autoload/        scripts chargés tout le temps (GameManager, GlobalScript)
├── Player/          le joueur
│   ├── Weapon/      ses tirs (normal, 2 canons, 3 canons)
│   ├── Health/      bonus de soin et apparition des bonus
│   └── Power/       bonus de pouvoir (vie max, Ratata 2 et 3 canons)
├── Ennemie/
│   ├── Asteroid/    petits et gros astéroïdes, et leur apparition
│   ├── Shooter/     vaisseaux ennemis, leur apparition
│   │   └── Weapon/  laser ennemi (un seul script pour les 4 lasers)
│   └── Boss/        boss du niveau 1, boss final, barre de vie du boss
├── Gameplay/        barres de vie et de pouvoir, menu pause, Game Over
└── Main/            accueil, choix du niveau, niveaux 1 et 2, boutons

scene/               les scènes (.tscn), même découpage
asset/               images, sons, musique, polices
GodotAssets/         pack d'interface (boutons, bannières)
addons/              extensions Godot
```

Chaque script commence par 1 ou 2 lignes qui disent ce qu'il fait et quelle scène l'utilise.

## Touches

| Action | Clavier | Manette |
|---|---|---|
| Bouger | ZQSD / WASD ou flèches | stick gauche |
| Tirer | Espace | bouton A |
| Sprint | Shift | gâchette droite |
| Pouvoir | Q / A | bouton X |
| Pause | Échap ou Entrée | bouton Start |
| Profil joueur | P | |
| Sauvegarder le joueur | F2 | |

## Garder le projet propre

- Déplace ou renomme les fichiers **depuis l'éditeur Godot** (glisser-déposer dans le panneau Système de fichiers). Godot met alors les scènes à jour tout seul.
- Garde chaque fichier `.gd.uid` à côté de son `.gd` : c'est l'identifiant que Godot utilise pour retrouver le script.
- Un nouveau script va dans le dossier `Script/` qui correspond à sa scène.

## Ce qui reste à décider

Ces fichiers ne sont utilisés par aucune scène, mais je les ai laissés au cas où tu en aurais besoin :

- Scènes : `spawn_localizater_lv_2/3/4.tscn`, `enemy_shooter_spawn_lv_2/3/4.tscn`, `Health_Bar.tscn`, `boss_final.tscn` (chargé mais jamais placé).
- Extensions : `addons/breakable_2d_sprites`, `addons/simple-gui-transitions`, `asset/better-terrain`, `GodotAssets/addons/yard` (aucune n'est activée).

## Bugs repérés (pas encore corrigés)

Le rangement n'a pas changé le jeu. Ces points changeraient son comportement, donc ils attendent ton accord :

1. **Sauvegarde du joueur** (`Game_Manager.gd`) : la lecture ne suit pas le même ordre que l'écriture, donc les valeurs rechargées sont mélangées. Il manque aussi `()` après `file.get_line` pour le skin, et le bouclier max reçoit la vie max.
2. **Petit astéroïde** (`asteroid.gd`) : quand il touche le joueur, le kill est compté 2 fois.
3. **Vaisseau ennemi** (`shooter.gd`) : il prépare 2 lasers mais n'en tire qu'un.
4. **Écran Game Over** (`game_over_bar.tscn`) : le chemin de l'image du bouton rouge contient un espace en trop. Godot la retrouve quand même grâce à son identifiant.
