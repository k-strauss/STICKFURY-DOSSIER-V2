# Étape 09 — Armes

## Objectif
Armes : réaliser cette partie du projet et valider avant de poursuivre.

## Actions dans Godot
Créer WeaponBase ou Resource de données; définir portée, puissance, vitesse, type et visuel; faire une arme prototype et une animation; répertorier 10 armes.

## Scripts et fichiers à consulter
Consulter le dossier `04_CODE/` et copier les scripts cités dans les chemins de projet indiqués. Les scripts sont des bases à intégrer, adapter et tester, pas des scènes automatiquement fonctionnelles.

## Procédure
1. Ouvrir le projet STICKFURY dans Godot 4.x.
2. Effectuer les actions dans l'ordre et sauvegarder.
3. Vérifier les noms de nodes, chemins, propriétés et Input Map.
4. Lire les erreurs éventuelles dans le panneau Debugger et les corriger.
5. Enregistrer captures ou notes de résultat dans le dossier tests si utile.

## Validation
Test: arme équipée visible et paramètres lus.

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
Créer une Resource WeaponData (le script weapon_base.gd est un prototype Resource) et sauvegarder une ressource .tres pour chaque arme. Paramètres: nom, bonus dégâts, portée, cooldown, type/visuel. Liste: katana, épée, marteau, lance, bâton, faux, arc énergétique, blaster, dagues doubles, épée énergétique. Ne pas modifier le gameplay avant que le prototype d'équipement soit fonctionnel. Test: charger et afficher les propriétés.

## Vérification
Sauvegarder la scène et la ressource; tester avec Run Current Scene et contrôler le panneau Debugger. Documenter les anomalies dans 05_TESTS/BUGS.md.
