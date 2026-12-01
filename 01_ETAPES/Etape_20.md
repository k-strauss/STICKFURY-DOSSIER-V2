# Étape 20 — IA de base

## Objectif
IA de base : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer BotController: états idle, approach, attack, defend; timers et distance; choisir actions limitées; copier scripts bots.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: bot suit, attaque, se défend et n'exécute pas plusieurs états simultanément.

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
Créer BotController Node dans scène bot; copier scripts/bots/bot_controller.gd. Assign target et fighter dans Inspector (NodePath ou references). Ce prototype approche la cible, il ne gère pas encore attaque/garde ni machine à états complète. Construire états Idle, Approach, Attack, Defend, Recover; transitions avec distance, timers et conditions; test: bot ne se bloque pas dans une boucle et ses actions respectent cooldowns.

## Validation
Run la scène de test; inspecter collision, références, propriétés et erreurs; faire une sauvegarde et consigner les bugs.
