# Étape 16 — Arènes et caméra

## Objectif
Arènes et caméra : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer ArenaBase.tscn avec Node2D, décor, sol StaticBody2D/CollisionShape2D, limites; Camera2D; copie camera_controller.gd; ajuster framing deux combattants.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: joueurs restent visibles; collisions sol.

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
Créer ArenaBase.tscn racine Node2D; Background Sprite2D; Floor StaticBody2D et CollisionShape2D rectangle; Limits/WallLeft et WallRight avec StaticBody2D/shape; Camera2D. Faire un fond placeholder; dimensionner floor et murs pour la zone de combat. Copier camera_controller.gd dans scripts/arenas et attacher uniquement si follow_target est assigné. Test: combattants sur sol, murs, caméra.

## Validation
Run la scène de test; inspecter collision, références, propriétés et erreurs; faire une sauvegarde et consigner les bugs.
