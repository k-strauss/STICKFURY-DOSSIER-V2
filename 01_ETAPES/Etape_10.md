# Étape 10 — Capacités et effets

## Objectif
Capacités et effets : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Définir capacité spéciale par fighter, cooldown et coût; créer scène VFX placeholder; script abilities/ability_controller.gd; lier déclenchement via Input Map.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: capacité déclenche une fois, cooldown bloque répétition.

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
Créer AbilityController (Node) dans le combattant ou un système dédié. Copier abilities/ability_controller.gd; l'attacher au node. Connecter une action ability via Input Map et appeler activate; créer un effet placeholder; définir cooldown_seconds dans Inspector. Le script prototype ne crée pas de VFX ni de dégâts: ces comportements devront être ajoutés au système de combat. Test: cooldown bloque l'activation répétée.

## Vérification
Sauvegarder la scène et la ressource; tester avec Run Current Scene et contrôler le panneau Debugger. Documenter les anomalies dans 05_TESTS/BUGS.md.
