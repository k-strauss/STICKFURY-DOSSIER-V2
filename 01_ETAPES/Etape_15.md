# Étape 15 — Super attaques et énergie

## Objectif
Super attaques et énergie : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Ajouter EnergyMeter, seuil, consommation; super animation et effet; verrouiller input pendant phase dédiée; gérer interruption selon règles.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: super seulement avec énergie; consommation une seule fois.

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
Ajouter variable énergie (0–100), gain lors de hits ou temps selon design; action super dédiée dans Input Map. Au seuil, consommer l'énergie une fois, lancer animation et VFX; désactiver contrôles pendant la phase si nécessaire. Définir dégâts et limites; ne pas laisser la super contourner les règles de collision ou de KO. Test: insuffisant = aucun déclenchement; seuil atteint = activation, consommation et cooldown/reset.

## Test à effectuer
Lancer la scène test; reproduire plusieurs fois le cas nominal et les cas limites; noter les erreurs dans 05_TESTS/BUGS.md; sauvegarder après correction.
