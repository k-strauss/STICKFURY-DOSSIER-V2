# Guide de structure des scènes

## Menu
Créer MenuMain.tscn: Control (MenuMain), MarginContainer, VBoxContainer, titre, boutons. Utiliser anchors/layout preset pour centrer. Les boutons doivent être reliés à des fonctions de navigation.

## Combat
Combat.tscn: Node2D (Combat), Arena instance, Fighters container, HUD instance, Timer de round, pause overlay. Le combat ne doit pas dépendre de chemins absolus fragiles.

## Combattant
FighterBase: CharacterBody2D; Sprite/AnimatedSprite2D; CollisionShape2D; Hitbox Area2D (activée pendant l'attaque); Hurtbox Area2D; nodes facultatifs pour effets. Définir les collisions sur layers/masks distincts et documenter.

## Arène
ArenaBase: Node2D; Background; Stage (StaticBody2D + CollisionShape2D); Limits; Foreground facultatif; Camera2D ou caméra contrôlée. Décor séparé des éléments de collision.

## UI
HUD: CanvasLayer; barres, labels et timer. Pause/results overlays peuvent être des Control séparés instanciés selon besoin.

Ces structures sont une cible de conception. Ajuster les nodes aux scripts utilisés, puis tester chaque scène isolément.
