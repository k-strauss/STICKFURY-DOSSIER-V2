# Étape 18 — Décor et effets d'arène

## Objectif
Décor et effets d'arène : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Assembler plans arrière, milieu, premier plan; parallaxe facultative; éclairage/particules sobre; protéger lisibilité; assets listés dans registre.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: effets ne masquent ni combattants ni HUD.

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
Assembler Background, Midground et Foreground avec Sprite2D ou Parallax2D selon besoins; placer en ordre de profondeur; préserver zone de combat dégagée; limiter effets de particules et éclairage pour performance. Importer ressources et consigner licences. Tester lisibilité à taille réelle et fenêtres différentes.

## Validation
Run la scène de test; inspecter collision, références, propriétés et erreurs; faire une sauvegarde et consigner les bugs.
