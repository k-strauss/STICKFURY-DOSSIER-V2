# Étape 25 — HUD, pause, résultats

## Objectif
HUD, pause, résultats.

## Actions dans Godot
Barres santé/énergie, timer, round, pause/reprise, résultats, rematch et menu; anchoring Control.

## Scripts à consulter
Consulter 04_CODE et copier les scripts cités dans les chemins de projet. Les bases de scripts nécessitent intégration et tests.

## Procédure
1. Ouvrir le projet Godot 4.x.
2. Effectuer les actions et sauvegarder.
3. Vérifier chemins, noms, propriétés et Input Map.
4. Lire/corriger les erreurs dans Debugger.
5. Consigner les bugs dans 05_TESTS/BUGS.md.

## Validation
Test: UI synchronisée au gameplay.

## Dépannage
Vérifier chemins, types de nodes, scripts, collisions et actions; lire l'erreur exacte avant correction.

## Checklist
- [ ] Réalisation
- [ ] Sauvegarde
- [ ] Test
- [ ] Bugs consignés
- [ ] Validation


## Guide détaillé complémentaire
Créer HUD.tscn root CanvasLayer; Control; HealthBar (ProgressBar), EnergyBar, labels fighters, timer/round; régler min/max; relier aux signaux des fighters. Créer PauseOverlay Control (Resume, Options, Quit to Menu) et ResultsPanel (Winner, Rematch, Menu). Utiliser process_mode pour overlay en pause si nécessaire. Test: bars synchronisées, pause bloque gameplay, reprise, rematch.

## Validation
Tester ce système en isolation puis dans le match; vérifier signaux, transitions et réinitialisation; noter bugs.
