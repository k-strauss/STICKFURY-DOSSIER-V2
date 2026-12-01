# Étape 12 — Mobilité avancée

## Objectif
Mobilité avancée : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Ajouter dash/événement esquive avec timer/cooldown; régler distance et durée; gérer invulnérabilité courte uniquement si définie; animation et feedback.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: dash ne peut pas être spam et conserve contrôle.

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
Créer action dash dans Input Map. Ajouter un timer/cooldown dans le contrôleur de mouvement ou un script MobilityController dédié. Au déclenchement, déplacer dans la direction du facing avec durée courte; empêcher double activation; éviter de modifier directement position au-delà des limites. Ajouter animation et effet seulement après validation du déplacement. Test: dash au sol et en l'air si autorisé; timer réinitialisé; pas de mouvement perpétuel.

## Test à effectuer
Lancer la scène test; reproduire plusieurs fois le cas nominal et les cas limites; noter les erreurs dans 05_TESTS/BUGS.md; sauvegarder après correction.
