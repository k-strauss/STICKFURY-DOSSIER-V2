# Schéma de fonctionnement du combat

```mermaid
flowchart TD
 A[Input joueur / décisions Bot] --> B[FighterInput ou Bot]
 B --> C[Fighter State Machine]
 C --> D{Action}
 D -->|Déplacement| E[Movement]
 D -->|Garde| F[Guard]
 D -->|Attaque| G[AttackController]
 D -->|Compétence| H[AbilityController]
 G --> I[Hitbox active pendant fenêtre]
 I --> J[Hurtbox cible]
 J --> K[DamageSystem]
 K --> L[Health / Hitstun / Knockback]
 L --> M{KO ?}
 M -->|Non| C
 M -->|Oui| N[RoundManager]
 N --> O[Results / round suivant]
```

## Cycle d'une attaque (à implémenter et tester)
1. Recevoir l'action attaque et vérifier cooldown/état.
2. Passer le combattant dans l'état d'attaque.
3. Démarrer l'animation et attendre le délai de démarrage (startup).
4. Activer la hitbox durant la fenêtre active.
5. Désactiver la hitbox à la fin de la fenêtre.
6. Si collision valide, appliquer dégâts, recul et hitstun; empêcher les doubles hits non désirés.
7. Terminer l'animation et revenir à l'état autorisé.

```mermaid
sequenceDiagram
 participant P as Attaquant
 participant H as Hitbox
 participant T as Cible
 participant D as DamageSystem
 P->>H: Début fenêtre active
 H->>T: Collision
 T->>D: Demande dégâts
 D->>T: Santé / recul / hitstun
 H-->>P: Fin fenêtre
 P->>P: Retour état neutre
```
