# Étape 04 — Conventions

## Objectif
Conventions : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Lire 00_GUIDE/CONVENTIONS.md; définir noms de scènes/nodes et scripts; définir actions via Project > Project Settings > Input Map; documenter les décisions.

## Scripts et fichiers à consulter
Aucun script obligatoire à ce stade. Consulter les documents du guide.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: actions sont listées dans le document de configuration.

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
Project > Project Settings > Input Map. Ajouter les actions du fichier CONFIGURATION_INPUTS.md et assigner les événements clavier via Add Event. Vérifier les noms en minuscules et underscores. Enregistrer les conventions de scènes/nodes/scripts dans CONVENTIONS.md. Ne pas utiliser un nom d'action dans le script qui n'a pas été créé dans Input Map. Tester chaque action dans un petit script temporaire avant gameplay.

## Contrôle de fin
Confirmer le résultat, sauvegarder et noter la version Godot. Si un écran diffère, rechercher le nom de la rubrique dans Project Settings ou la documentation correspondant à la version installée.
