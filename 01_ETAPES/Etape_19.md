# Étape 19 — Audio

## Objectif
Audio : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer AudioStreamPlayer/Player2D; importer musiques et SFX; gérer volume, bus, mute et variations; AudioManager central.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: effets/musique, volumes, mute, absence de clipping.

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
Créer AudioManager Node; AudioStreamPlayer pour musique et effets globaux; AudioStreamPlayer2D pour sons positionnels. Importer SFX sous assets/audio; assigner streams via Inspector; utiliser bus Audio (Master, Music, SFX) dans Audio. Connecter mute/volume UI plus tard. Test: son, pause, volume et absence de saturation.

## Validation
Run la scène de test; inspecter collision, références, propriétés et erreurs; faire une sauvegarde et consigner les bugs.
