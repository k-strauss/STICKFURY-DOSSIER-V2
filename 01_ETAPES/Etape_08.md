# Étape 08 — Combattants et données

## Objectif
Combattants et données : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer data de 12 combattants; commencer par 2 prototypes; définir vitesse, santé, dégâts, portée et capacité; copier fichers/fighter_base.gd et données exemples.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: sélection de données change stats affichées.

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
Créer un dossier par combattant dans data/fighters ou scenes/fighters. Utiliser une fiche de données (Resource, JSON ou dictionnaire) avec id, nom, santé, vitesse, dégâts, capacité, portrait, sprites et description. Définir profils distincts, mais commencer par 2 prototypes (Blaze/Pulse) pour valider l'architecture. Ensuite créer les 12 fiches. Test: afficher nom et valeurs d'une fiche à l'écran ou dans debug.

## Vérification
Sauvegarder la scène et la ressource; tester avec Run Current Scene et contrôler le panneau Debugger. Documenter les anomalies dans 05_TESTS/BUGS.md.
