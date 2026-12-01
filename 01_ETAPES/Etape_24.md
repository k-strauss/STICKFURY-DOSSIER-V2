# Étape 24 — Menu et sélection

## Objectif
Menu et sélection.

## Actions dans Godot
Control menu: Jouer, Modes, Combattants, Options, Quitter; sélection via boutons/listes; navigation clavier.

## Scripts à consulter
Consulter 04_CODE et copier les scripts cités dans les chemins de projet. Les bases de scripts nécessitent intégration et tests.

## Procédure
1. Ouvrir le projet Godot 4.x.
2. Effectuer les actions et sauvegarder.
3. Vérifier chemins, noms, propriétés et Input Map.
4. Lire/corriger les erreurs dans Debugger.
5. Consigner les bugs dans 05_TESTS/BUGS.md.

## Validation
Test: chaque bouton ouvre l'écran attendu.

## Dépannage
Vérifier chemins, types de nodes, scripts, collisions et actions; lire l'erreur exacte avant correction.

## Checklist
- [ ] Réalisation
- [ ] Sauvegarde
- [ ] Test
- [ ] Bugs consignés
- [ ] Validation


## Guide détaillé complémentaire
Créer MenuMain.tscn root Control; MarginContainer puis VBoxContainer; Label titre; Buttons Play, Modes, Fighters, Options, Quit. Ajuster anchors/spacing dans Inspector; connect signals pressed via Node > Signals ou code. Les boutons ouvrent scènes/panneaux. Utiliser Theme pour style commun. Test: clavier, focus, boutons et résolution.

## Validation
Tester ce système en isolation puis dans le match; vérifier signaux, transitions et réinitialisation; noter bugs.
