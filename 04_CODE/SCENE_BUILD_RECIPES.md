# Recettes de scènes – instructions d'assemblage

## Fighter.tscn
Créer CharacterBody2D nommé Fighter. Ajouter CollisionShape2D capsule, Sprite2D/AnimatedSprite2D, Marker2D nommé AttackOrigin, Area2D nommé Hitbox (CollisionShape2D enfant) et Node nommé AttackController. Attacher fighter_base.gd au corps. Attacher attack_controller.gd au contrôleur et assigner Hitbox dans Inspector. Créer une scène séparée de hitbox si besoin. Ne pas connecter deux signaux identiques.

## Hitbox
Area2D + CollisionShape2D (rectangle). Désactiver monitoring au démarrage; script Hitbox. Connecter body_entered à _on_body_entered. Utiliser layers/masks pour détecter les combattants uniquement. Ajuster taille/position par animation et désactiver après la fenêtre d'attaque.

## Arena
Node2D, arrière-plan Sprite2D, plateformes StaticBody2D + CollisionShape2D, limites invisibles, Camera2D ou caméra contrôlée, deux Marker2D spawn. Attacher arena_base.gd et régler bounds.

## Combat
Node2D parent; Arena instance; Fighters; CanvasLayer HUD; Timer; Node RoundManager. Ajouter les signaux KO, afficher résultat, puis reset round. Connecter les chemins dans Inspector.

## Menu
Control root, VBoxContainer, boutons et panels. Connecter pressed aux méthodes; menu_controller.gd peut ouvrir/masquer les panels. Éviter les appels à des scènes non assignées.
