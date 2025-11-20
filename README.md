# Air Combat Game - Jeu de Combat Aérien 3D

## Description
Un jeu de combat aérien en 3D où vous contrôlez un avion de chasse qui doit éliminer 50 soldats ennemis tout en évitant leurs tirs.

## Caractéristiques
- **Avion de chasse** avec 100 points de vie
- **50 soldats ennemis** qui tirent sur l'avion
- **Environnement 3D** avec murs et arbres
- **2 niveaux de difficulté** :
  - Niveau 1 (Facile) : Les soldats tirent moins rapidement
  - Niveau 2 (Difficile) : Les soldats tirent plus rapidement et sont plus précis
- **Interface HUD** affichant en temps réel :
  - La santé restante de l'avion
  - Le nombre de soldats restants

## Conditions de victoire/défaite
- **VICTOIRE** : Éliminez tous les 50 soldats
- **DÉFAITE** : Votre avion atteint 0 points de vie

## Contrôles
- **Z / W** : Avancer
- **S** : Reculer
- **Q / A** : Tourner à gauche
- **D** : Tourner à droite
- **ESPACE** : Tirer

## Installation
1. Téléchargez et installez Godot 4.3 ou supérieur depuis https://godotengine.org/
2. Ouvrez Godot Engine
3. Cliquez sur "Import"
4. Naviguez vers le dossier du jeu et sélectionnez le fichier `project.godot`
5. Cliquez sur "Import & Edit"
6. Appuyez sur F5 ou cliquez sur le bouton "Play" pour lancer le jeu

## Structure du projet
```
air_combat_game/
├── project.godot          # Configuration du projet
├── scenes/                # Scènes du jeu
│   ├── main_menu.tscn    # Menu principal
│   ├── game.tscn         # Scène principale du jeu
│   ├── player.tscn       # Avion du joueur
│   ├── soldier.tscn      # Soldat ennemi
│   ├── bullet.tscn       # Projectile
│   └── hud.tscn          # Interface utilisateur
└── scripts/               # Scripts GDScript
    ├── main_menu.gd      # Logique du menu
    ├── game.gd           # Gestionnaire principal du jeu
    ├── player.gd         # Contrôles de l'avion
    ├── soldier.gd        # IA des soldats
    ├── bullet.gd         # Physique des projectiles
    ├── hud.gd            # Interface
    └── game_state.gd     # État global du jeu
```

## Gameplay
1. Au démarrage, choisissez votre niveau de difficulté
2. L'avion apparaît au centre de la carte
3. 50 soldats sont répartis aléatoirement sur la carte
4. Les soldats visent et tirent automatiquement sur l'avion
5. Déplacez-vous pour éviter les tirs et éliminez tous les soldats
6. Chaque tir ennemi qui touche l'avion retire 1 point de vie
7. Chaque tir de l'avion qui touche un soldat l'élimine instantanément

## Notes techniques
- Moteur : Godot 4.3+
- Langage : GDScript
- Rendu : 3D avec Forward+
- Caméra : Vue en troisième personne suivant l'avion

Bon jeu ! 🚁✈️
