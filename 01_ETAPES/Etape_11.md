# Étape 11 — Déplacements

## Objectif
Déplacements : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Configurer actions move_left/right, jump, crouch, block; appliquer gravité, vitesse et friction; utiliser CharacterBody2D velocity et move_and_slide.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: déplacements, saut, sol et limites vérifiés.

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
Dans fighter_base.gd, la base lit move_left/right, jump et block; dans Input Map, vérifier que les actions sont définies. Ajouter un sol test: Node2D, StaticBody2D nommé Floor, CollisionShape2D rectangle long placé sous combattant. Ajouter une scène FighterBase; Run Current Scene. Vérifier gravité, sol, saut, directions et garde. Le prototype ne comprend pas encore les animations ni un contrôle joueur 2 complet.

## Test à effectuer
Lancer la scène test; reproduire plusieurs fois le cas nominal et les cas limites; noter les erreurs dans 05_TESTS/BUGS.md; sauvegarder après correction.
