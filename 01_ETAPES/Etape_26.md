# Étape 26 — Progression et sauvegarde

## Objectif
Progression et sauvegarde.

## Actions dans Godot
XP, déblocages, skins, stats; JSON FileAccess dans user://; gérer fichier absent ou invalide.

## Scripts à consulter
Consulter 04_CODE et copier les scripts cités dans les chemins de projet. Les bases de scripts nécessitent intégration et tests.

## Procédure
1. Ouvrir le projet Godot 4.x.
2. Effectuer les actions et sauvegarder.
3. Vérifier chemins, noms, propriétés et Input Map.
4. Lire/corriger les erreurs dans Debugger.
5. Consigner les bugs dans 05_TESTS/BUGS.md.

## Validation
Test: progression persiste après relancement.

## Dépannage
Vérifier chemins, types de nodes, scripts, collisions et actions; lire l'erreur exacte avant correction.

## Checklist
- [ ] Réalisation
- [ ] Sauvegarde
- [ ] Test
- [ ] Bugs consignés
- [ ] Validation


## Guide détaillé complémentaire
Créer SaveManager Node et copier save_manager.gd dans scripts/save; attacher. Tester fonctions save_data/load_data avec dictionnaire exemple. En jeu, conserver XP, combats, succès, déblocages; appeler sauvegarde après match et chargement au lancement. Les données JSON ne doivent pas contenir secrets. Test: fichier user:// créé, validité JSON, corruption gérée avec valeurs par défaut.

## Validation finale de l'étape
Tester le résultat sur une build ou scène de test; conserver une copie; noter la date et les anomalies dans le suivi.
