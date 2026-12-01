# Étape 07 — Animations

## Objectif
Animations : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer SpriteFrames sur AnimatedSprite2D ou AnimationPlayer; animations idle, run, attack, hurt, block, jump, KO. Importer sprite temporaire; régler FPS et boucle.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: chaque animation joue et ne contient pas de frame manquante.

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
Si sprite sheet: sélectionner AnimatedSprite2D, propriété SpriteFrames > New SpriteFrames, ouvrir panneau frames; créer animations idle/run/attack/hurt/block/jump/KO et importer frames par animation. Régler FPS, loop uniquement pour idle/run. Si placeholders, créer poses simples temporairement. Ne pas déclencher toutes les animations simultanément; le script de combat devra choisir les animations. Tester chacune avec preview.

## Vérification
Sauvegarder la scène et la ressource; tester avec Run Current Scene et contrôler le panneau Debugger. Documenter les anomalies dans 05_TESTS/BUGS.md.
