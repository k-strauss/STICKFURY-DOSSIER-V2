# Schémas de scènes — arbres de nœuds Godot

## 1. FighterBase.tscn
```text
FighterBase (CharacterBody2D) [fighter_base.gd]
├── Visual (Node2D)
│   └── AnimatedSprite2D
├── BodyCollision (CollisionShape2D)
├── Hurtbox (Area2D) [hurtbox.gd]
│   └── HurtboxShape (CollisionShape2D)
├── Hitbox (Area2D) [hitbox.gd] — désactivée au repos
│   └── HitboxShape (CollisionShape2D)
├── WeaponPivot (Node2D)
│   └── WeaponSprite (Sprite2D)
└── Effects (Node2D)
```
**À faire dans l'éditeur:** régler les shapes, layers/masks, animations, et vérifier que la hitbox n'est activée que durant la fenêtre d'attaque.

## 2. ArenaBase.tscn
```text
ArenaBase (Node2D) [arena_base.gd]
├── Background (ParallaxBackground ou Sprite2D)
├── Stage (StaticBody2D)
│   ├── Floor (CollisionShape2D)
│   └── Platforms (Node2D)
├── SpawnPoints (Node2D)
│   ├── PlayerSpawn (Marker2D)
│   └── EnemySpawn (Marker2D)
├── Bounds (Node2D)
├── Props (Node2D)
├── Foreground (Node2D)
└── CameraRig (Node2D)
    └── Camera2D
```

## 3. Combat.tscn
```text
Combat (Node2D)
├── Arena (instance ArenaBase)
├── Fighters (Node2D)
│   ├── Player (instance FighterBase)
│   └── Opponent (instance FighterBase)
├── RoundManager (Node)
├── MatchTimer (Timer)
├── HUD (instance HUD)
└── OverlayLayer (CanvasLayer)
    ├── PauseOverlay (instance)
    └── Results (instance)
```

## 4. HUD.tscn
```text
HUD (CanvasLayer)
└── HUDRoot (Control)
    ├── TopBar (HBoxContainer)
    │   ├── PlayerPanel (Control)
    │   │   ├── Name (Label)
    │   │   └── Health (ProgressBar)
    │   ├── TimerLabel (Label)
    │   └── OpponentPanel (Control)
    │       ├── Name (Label)
    │       └── Health (ProgressBar)
    ├── ComboLabel (Label)
    └── RoundLabel (Label)
```

## 5. MainMenu.tscn
```text
MainMenu (Control)
├── Background (TextureRect)
├── SafeArea (MarginContainer)
│   └── MenuColumn (VBoxContainer)
│       ├── Logo (TextureRect ou Label)
│       ├── QuickFight (Button)
│       ├── Training (Button)
│       ├── LocalDuel (Button)
│       ├── Tournament (Button)
│       ├── Survival (Button)
│       ├── Fighters (Button)
│       ├── Settings (Button)
│       └── Quit (Button)
└── VersionLabel (Label)
```

## 6. CharacterSelect.tscn
```text
CharacterSelect (Control)
├── Background
├── Header (HBoxContainer)
├── SelectionArea (HBoxContainer)
│   ├── PlayerSelection (Panel)
│   │   ├── FighterPreview
│   │   ├── FighterName
│   │   └── Stats
│   ├── VS (Label)
│   └── OpponentSelection (Panel)
├── FighterGrid (GridContainer)
└── BottomBar (HBoxContainer)
    ├── Back (Button)
    └── Confirm (Button)
```

## 7. PauseOverlay.tscn et Results.tscn
```text
PauseOverlay (Control)
└── Panel
    └── VBoxContainer
        ├── Resume
        ├── Restart
        ├── Settings
        └── ReturnToMenu

Results (Control)
└── Panel
    └── VBoxContainer
        ├── WinnerLabel
        ├── Stats
        ├── Rematch
        └── ReturnToMenu
```
