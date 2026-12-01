# Étape 03 — Arborescence

## Objectif
Arborescence : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Dans FileSystem, créer scenes/main, menu, fighters, arenas, ui, modes; scripts/core, fighters, combat, weapons, abilities, arenas, bots, modes, ui, progression, save, audio; assets; data; tests.

## Scripts et fichiers à consulter
Aucun script obligatoire à ce stade. Consulter les documents du guide.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: dossiers présents; aucun doublon de nom.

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
Dans le FileSystem, clic droit res:// > Create Folder. Créer les dossiers scenes puis main/menu/fighters/arenas/ui/modes; scripts puis core/fighters/combat/weapons/abilities/arenas/bots/modes/ui/progression/save/audio; assets puis fighters/animations/arenas/weapons/effects/audio/ui/fonts; data/fighters/weapons/arenas; tests. Créer un dossier à la fois et vérifier les chemins. Cette arborescence est celle du projet Godot, pas celle du dépôt documentaire.

## Contrôle de fin
Confirmer le résultat, sauvegarder et noter la version Godot. Si un écran diffère, rechercher le nom de la rubrique dans Project Settings ou la documentation correspondant à la version installée.
