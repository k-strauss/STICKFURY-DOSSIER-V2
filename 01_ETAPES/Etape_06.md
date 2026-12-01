# Étape 06 — Stickman de base

## Objectif
Stickman de base : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer FighterBase.tscn: CharacterBody2D; enfants Sprite2D et CollisionShape2D. Configurer shape Capsule/Rectangle; placer visuel temporaire; script fighters/fighter_base.gd.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: scène instanciée; collision et position visibles.

## En cas de problème
- Vérifier les chemins et noms (sensibles aux fautes de frappe).
- Vérifier le type de node et le script attaché.
- Vérifier les collisions, layers/masks et actions Input Map.
- Lire l'erreur exacte avant de modifier le script.
- Consigner dans `05_TESTS/BUGS.md`.

## Checklist
- [ ] Actions réalisées
- [ ] Projet sauvegardé
- [ ] Test de l'étape effectué
- [ ] Bug éventuel consigné
- [ ] Étape validée


## Guide détaillé complémentaire
Créer FighterBase.tscn: Scene > New Scene; racine CharacterBody2D renommée FighterBase. Ajouter Sprite2D et CollisionShape2D. Dans CollisionShape2D, Shape > New CapsuleShape2D ou RectangleShape2D; ajuster hauteur/largeur autour du placeholder. Ajouter Hurtbox (Area2D) avec CollisionShape2D et configurer layers/masks distincts. Copier 04_CODE/fighters/fighter_base.gd dans scripts/fighters/fighter_base.gd et attacher au root. Le script prototype suppose les actions Input Map du guide. Pour tester: instancier dans une scène test avec sol StaticBody2D, puis Run Current Scene.

## Vérification
Sauvegarder la scène et la ressource; tester avec Run Current Scene et contrôler le panneau Debugger. Documenter les anomalies dans 05_TESTS/BUGS.md.
