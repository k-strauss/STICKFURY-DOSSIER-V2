# Étape 13 — Hitboxes et attaques

## Objectif
Hitboxes et attaques : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer AttackArea (Area2D) et CollisionShape2D séparés; activer lors d'une fenêtre d'attaque; détecter collision via signal; désactiver à la fin; régler layers/masks.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: hitbox inactive hors fenêtre; touche une cible, pas soi-même.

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
Dans scène fighter, ajouter AttackHitbox (Area2D) avec CollisionShape2D, initialement désactivée; ajouter Hurtbox (Area2D) distincte. Configurer collision layer/mask pour que hitbox détecte hurtbox adversaire, pas son propre combattant. Définir fenêtre active dans animation via AnimationPlayer/Animation events ou timer; à la fin désactiver. Lors du signal area_entered, filtrer cible et appliquer une seule fois par attaque. Le prototype AttackController actuel accepte une cible directe et ne remplace pas ce système.

## Test à effectuer
Lancer la scène test; reproduire plusieurs fois le cas nominal et les cas limites; noter les erreurs dans 05_TESTS/BUGS.md; sauvegarder après correction.
