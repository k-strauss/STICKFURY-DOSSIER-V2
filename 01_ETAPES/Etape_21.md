# Étape 21 — Difficultés

## Objectif
Difficultés.

## Actions dans Godot
Paramètres Easy/Normal/Hard: délais décisionnels, agressivité, défense; privilégier des comportements plutôt que des avantages injustes.

## Scripts à consulter
Consulter 04_CODE et copier les scripts cités dans les chemins de projet. Les bases de scripts nécessitent intégration et tests.

## Procédure
1. Ouvrir le projet Godot 4.x.
2. Effectuer les actions et sauvegarder.
3. Vérifier chemins, noms, propriétés et Input Map.
4. Lire/corriger les erreurs dans Debugger.
5. Consigner les bugs dans 05_TESTS/BUGS.md.

## Validation
Test: difficultés différenciées.

## Dépannage
Vérifier chemins, types de nodes, scripts, collisions et actions; lire l'erreur exacte avant correction.

## Checklist
- [ ] Réalisation
- [ ] Sauvegarde
- [ ] Test
- [ ] Bugs consignés
- [ ] Validation


## Guide détaillé complémentaire
Créer Resource ou dictionnaire de réglages pour Easy/Normal/Hard. Paramétrer délais de décision, taux d'attaque, défense et récupération; éviter multiplicateurs dégâts/santé injustes. Sélection difficulté avant match et transmettre settings au bot. Test: même scène, comparer comportement; vérifier que toutes options restent jouables.

## Validation
Tester ce système en isolation puis dans le match; vérifier signaux, transitions et réinitialisation; noter bugs.
