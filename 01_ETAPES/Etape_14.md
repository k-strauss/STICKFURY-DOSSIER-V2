# Étape 14 — Dégâts, garde et combos

## Objectif
Dégâts, garde et combos : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Ajouter health, hurt state, block, stun et combo timer; appliquer dégâts selon hit confirmé; éviter double-hit d'une même cible; interface debug.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: dégâts, garde, remise à zéro combo, KO cohérents.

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
Ajouter une fonction apply_damage sur Fighter; vérifier blocage, health minimum 0 et KO. Connecter hitbox confirmée au DamageSystem. ComboSystem peut être ajouté comme node et attaché avec combo_system.gd; tester register_hit et timeout. Définir règles: dégâts de garde réduits, stun/recul, reset combo si fenêtre expirée. Test: une attaque ne frappe pas plusieurs fois sans intention; KO n'est pas réactivé par dégâts.

## Test à effectuer
Lancer la scène test; reproduire plusieurs fois le cas nominal et les cas limites; noter les erreurs dans 05_TESTS/BUGS.md; sauvegarder après correction.
