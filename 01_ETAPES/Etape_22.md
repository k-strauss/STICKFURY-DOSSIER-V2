# Étape 22 — Combat rapide, entraînement, duel local

## Objectif
Combat rapide, entraînement, duel local.

## Actions dans Godot
ModeManager; combat bot, training avec reset, duel local avec deux profils de commandes; transitions de menu.

## Scripts à consulter
Consulter 04_CODE et copier les scripts cités dans les chemins de projet. Les bases de scripts nécessitent intégration et tests.

## Procédure
1. Ouvrir le projet Godot 4.x.
2. Effectuer les actions et sauvegarder.
3. Vérifier chemins, noms, propriétés et Input Map.
4. Lire/corriger les erreurs dans Debugger.
5. Consigner les bugs dans 05_TESTS/BUGS.md.

## Validation
Test: chaque mode démarre, pause, résultat et retour menu.

## Dépannage
Vérifier chemins, types de nodes, scripts, collisions et actions; lire l'erreur exacte avant correction.

## Checklist
- [ ] Réalisation
- [ ] Sauvegarde
- [ ] Test
- [ ] Bugs consignés
- [ ] Validation


## Guide détaillé complémentaire
Créer ModeManager qui démarre les scènes/rounds; Quick Fight sélectionne combattant et bot; Training désactive ou réinitialise dégâts et permet repositionnement; Local Duel instancie deux fighters avec actions Input Map P1/P2. Définir écran de résultats et retour. Test: mode par mode, deux rounds, pause et retour menu.

## Validation
Tester ce système en isolation puis dans le match; vérifier signaux, transitions et réinitialisation; noter bugs.
