# Étape 05 — Gestionnaire central

## Objectif
Gestionnaire central : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer Node nommé GameManager dans une scène test; copier core/game_manager.gd vers scripts/core; attacher script; ajouter scène à Autoload si architecture validée (Project Settings > Globals > Autoload).

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: message de démarrage ou variables centrales accessibles.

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
Créer une scène de test Node; nommer le node racine GameManagerTest; enregistrer scenes/main/GameManagerTest.tscn. Créer scripts/core/game_manager.gd dans le projet à partir de 04_CODE/core/game_manager.gd, puis sélectionner racine, Attach Script et choisir le script existant. Vérifier que le script s'attache sans erreur. Pour Autoload: Project > Project Settings > Globals/Autoload, sélectionner le script ou scène, donner le nom GameManager et ajouter; n'utiliser cette méthode que si la scène/script est conçu comme singleton. Test: afficher un signal ou inspecter current_mode/round_number.

## Contrôle de fin
Confirmer le résultat, sauvegarder et noter la version Godot. Si un écran diffère, rechercher le nom de la rubrique dans Project Settings ou la documentation correspondant à la version installée.
