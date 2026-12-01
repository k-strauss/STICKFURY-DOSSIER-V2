# Étape 17 — Interactions et plateformes

## Objectif
Interactions et plateformes : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Ajouter éléments d'arène testés (plateformes, zones ou objets); collisions distinctes; règles simples et réinitialisation en round; pas d'interaction décorative nuisible.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: interaction fonctionne, reset après round.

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
Décider si l'arène aura hazards/plateformes. Pour prototype: créer une zone Area2D avec collision et signal; script local applique un effet défini, reset à chaque round. Ne pas ajouter de hazard avant que le combat standard soit fiable. Tester zone avec un personnage, vérifier activation unique, sortie et reset.

## Validation
Run la scène de test; inspecter collision, références, propriétés et erreurs; faire une sauvegarde et consigner les bugs.
