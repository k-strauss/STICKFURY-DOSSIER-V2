# Schémas visuels — Arborescence STICKFURY

> Arborescence cible du projet Godot. Les dossiers/fichiers marqués « à créer » ne sont pas forcément présents à ce stade.

```text
STICKFURY/
├── project.godot
├── scenes/
│   ├── main/
│   │   ├── Main.tscn
│   │   ├── MainMenu.tscn
│   │   └── CharacterSelect.tscn
│   ├── combat/
│   │   ├── Combat.tscn
│   │   ├── HUD.tscn
│   │   └── PauseOverlay.tscn
│   ├── fighters/
│   │   └── FighterBase.tscn
│   ├── arenas/
│   │   └── ArenaBase.tscn
│   └── ui/
│       ├── Results.tscn
│       └── Settings.tscn
├── scripts/
│   ├── core/
│   ├── fighters/
│   ├── combat/
│   ├── weapons/
│   ├── arenas/
│   ├── bots/
│   ├── modes/
│   ├── ui/
│   ├── progression/
│   ├── audio/
│   └── save/
├── assets/
│   ├── fighters/
│   ├── arenas/
│   ├── weapons/
│   ├── effects/
│   ├── ui/
│   ├── audio/
│   └── fonts/
└── data/
    ├── fighters/
    ├── weapons/
    └── arenas/
```

## Flux de chargement des scènes
```mermaid
flowchart TD
 A[Main.tscn] --> B[MainMenu.tscn]
 B --> C[CharacterSelect.tscn]
 C --> D[Combat.tscn]
 D --> E[ArenaBase instance]
 D --> F[FighterBase joueur]
 D --> G[FighterBase adversaire]
 D --> H[HUD]
 H --> I[PauseOverlay]
 D --> J[Results]
 J --> B
```

## Découpage en responsabilité
- **Scenes:** nœuds, disposition, instances et liens.
- **Scripts:** logique, règles, événements et gestion de données.
- **Assets:** images, animations, sons, polices.
- **Data:** paramètres de combattants, armes, arènes et modes.
