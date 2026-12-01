# Étape 23 — Tournoi, survie, boss

## Objectif
Tournoi, survie, boss.

## Actions dans Godot
Bracket tournoi; rounds survie; boss à phases avec conditions et resets.

## Scripts à consulter
Consulter 04_CODE et copier les scripts cités dans les chemins de projet. Les bases de scripts nécessitent intégration et tests.

## Procédure
1. Ouvrir le projet Godot 4.x.
2. Effectuer les actions et sauvegarder.
3. Vérifier chemins, noms, propriétés et Input Map.
4. Lire/corriger les erreurs dans Debugger.
5. Consigner les bugs dans 05_TESTS/BUGS.md.

## Validation
Test: transitions sans softlock.

## Dépannage
Vérifier chemins, types de nodes, scripts, collisions et actions; lire l'erreur exacte avant correction.

## Checklist
- [ ] Réalisation
- [ ] Sauvegarde
- [ ] Test
- [ ] Bugs consignés
- [ ] Validation


## Guide détaillé complémentaire
Tournoi: liste participants et bracket simple; avancer le gagnant vers prochain match. Survie: compteur et difficulté progressive entre combats. Boss: phases conditionnées à health thresholds, patterns télégraphiés et reset. Séparer chaque mode en script/scène dédiée. Test: toutes transitions, défaite, victoire, reprise et menu; empêcher boucle ou scène bloquée.

## Validation
Tester ce système en isolation puis dans le match; vérifier signaux, transitions et réinitialisation; noter bugs.
