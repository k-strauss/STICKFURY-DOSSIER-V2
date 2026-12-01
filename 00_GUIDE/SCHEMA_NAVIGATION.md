# Schéma de navigation — écrans

```mermaid
flowchart TD
 M[Menu principal] --> Q[Combat rapide]
 M --> T[Entraînement]
 M --> L[Duel local]
 M --> C[Choix combattants]
 M --> TO[Tournoi]
 M --> S[Survie]
 M --> F[Collection / fighters]
 M --> O[Options]
 Q --> C
 T --> C
 L --> C
 TO --> C
 S --> C
 C --> A[Choix arène]
 A --> G[Combat]
 G --> P[Pause]
 P -->|Reprendre| G
 P -->|Quitter| M
 G --> R[Résultats]
 R -->|Rejouer| G
 R -->|Menu| M
```

> Ce schéma décrit la navigation visée. Les boutons et transitions devront être reliés dans les scènes et testés.
