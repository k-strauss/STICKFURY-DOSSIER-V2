# Audit technique global — STICKFURY-DOSSIER-V2

Date : 2 décembre 2026  
Branche examinée : `main`

## Résultat de l'audit

Le dépôt contient 114 fichiers suivis : 78 documents Markdown, des scripts GDScript, un outil de conversion DOCX et un workflow GitHub Actions. Il couvre la vision du jeu, 30 étapes, 12 combattants, 8 arènes, 10 armes, les modes, les assets, les tests et l'export.

**Conclusion : le dépôt est un dossier de conception accompagné de prototypes de scripts. Ce n'est pas encore un projet Godot directement jouable.** Il manque notamment `project.godot`, les scènes `.tscn` assemblées, les ressources graphiques/audio finales et des tests exécutés dans Godot.

## Corrections de code réalisées

- Le combattant accepte un préfixe d'actions configurable au lieu d'être bloqué sur P1.
- Le bot peut piloter un combattant via une direction externe sans que le contrôle joueur écrase son mouvement.
- La garde réduit les dégâts dans le traitement des coups.
- La hitbox ignore son propriétaire et ne touche chaque cible qu'une fois par activation.
- Le contrôleur d'attaque vérifie la hitbox et évite les attaques simultanées.
- Le bot vérifie ses références et s'arrête si l'un des combattants est KO.
- Le gestionnaire de match vérifie le changement de scène.
- La sauvegarde vérifie lecture/écriture et versionne le format.
- La sélection de combattant gère une liste vide.
- Le gestionnaire d'armes utilise `WeaponData`.
- Le gain d'expérience refuse les valeurs négatives ou nulles.
- Le tournoi évite les doublons et gère le dernier participant.

## Points bloquants avant de déclarer le jeu terminé

### Projet et scènes
- Créer un vrai projet Godot avec `project.godot`.
- Créer Menu, Combat, Fighter, Arène, HUD, Pause et Résultats en scènes.
- Définir les collisions, layers/masks, spawns et références exportées.
- Connecter KO, rounds, HUD et résultats.

### Contrôles et gameplay
- Définir les actions Input Map P1 et P2.
- Connecter attaques, attaque lourde, dash, capacité et interaction.
- Ajouter le contrôle réel du deuxième joueur local.
- Gérer équipes, fenêtres de coups et coups multiples.
- Terminer timer de round, égalité, victoire et remise à zéro.

### Systèmes annoncés
- Les 12 combattants, 10 armes et 8 arènes sont encore des concepts : leurs statistiques, ressources et scènes individuelles sont à produire.
- Tournoi, survie et boss ont besoin de conditions de progression et de fin.
- Progression, succès et déblocages doivent être unifiés avec la sauvegarde.
- Menus et HUD doivent être réellement assemblés et reliés.

### Art, audio et licences
- Les placeholders ne remplacent pas les sprites, animations, effets, sons et musiques définitifs.
- Chaque ressource doit avoir source, auteur, licence et attribution dans le registre.
- Vérifier les droits de redistribution avant publication.

### Qualité et publication
- Ouvrir le projet dans la version Godot retenue et lancer les validations.
- Corriger les erreurs et avertissements significatifs.
- Tester clavier, manette, duel local, bot, sauvegarde, pause et redémarrage.
- Exporter une build PC de test avant de préparer Android sur appareil réel.

## Règle de statut

La présence d'un script ne prouve pas qu'une fonctionnalité est intégrée. Une fonctionnalité ne sera marquée **VALIDÉE** qu'après intégration dans une scène, exécution dans Godot et réussite d'un test reproductible. Les autres restent **À INTÉGRER**, **À TESTER** ou **À PRODUIRE**.

## Séquence de finalisation recommandée

1. Projet Godot minimal et Input Map.
2. Scène de test avec deux combattants et une arène.
3. Déplacement, saut, garde et duel local.
4. Hitbox/hurtbox, dégâts, KO et rounds.
5. Bot et entraînement.
6. Menus, HUD, pause et résultats.
7. Roster, armes, capacités et arènes.
8. Modes avancés, progression et sauvegarde.
9. Assets finaux, accessibilité et équilibrage.
10. Tests complets, export PC, puis Android.

Ce rapport est volontairement honnête : les corrections améliorent les bases, mais ne certifient pas un jeu fini tant que les scènes et tests réels ne sont pas présents.
