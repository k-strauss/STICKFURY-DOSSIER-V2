# STICKFURY-DOSSIER-V2

## Dossier V2
Les guides de référence, étapes 01 à 30, scripts GDScript de départ, tests, références artistiques et notes d'export sont disponibles dans les dossiers du dépôt. Les documents sont en Markdown et leurs versions DOCX sont générées par GitHub Actions.

## Guides techniques complémentaires
- `00_GUIDE/CONFIGURATION_INPUTS.md`: Input Map et contrôles clavier/local.
- `00_GUIDE/SCENES_DETAIL.md`: structures de scènes recommandées.
- `00_GUIDE/COMBAT_RULES.md`: règles et valeurs de prototype.
- `03_ASSETS/CHARACTER_ASSET_GUIDE.md`: production de sprites et animations.
- `03_ASSETS/ARENA_ASSET_GUIDE.md`: conception des arènes.
- `01_ETAPES/Etape_01.md` à `Etape_30.md`: guides enrichis avec instructions supplémentaires.

## Contenu du projet
Le dossier comprend les guides de conception, les 30 étapes de construction, les profils de combattants, les modes de jeu, les arènes, les armes, les contrôles, les schémas, les ressources et les prototypes GDScript.

**Statut honnête :** le dossier décrit le processus de construction et fournit des prototypes. Les scènes doivent être assemblées dans Godot, les scripts validés ensemble, les assets réalisés/ajoutés, puis les tests et exports effectués. Le dépôt ne contient pas encore un jeu assemblé et certifié jouable.

## Export LibreOffice / Word (DOCX)
Le convertisseur `tools/convert_markdown_to_docx.py` et le workflow `.github/workflows/convert-docx.yml` génèrent un fichier DOCX par document Markdown, en conservant les dossiers d'origine. Les fichiers de code GDScript, images et autres ressources restent dans leur format natif.


## Audit et corrections techniques (2 décembre 2026)
- Audit global : `00_GUIDE/AUDIT_ET_PLAN_FINALISATION.md`.
- Les scripts de combattant, hitbox, attaques, bot, gestionnaire de match, sauvegarde, sélection, armes, XP et tournoi ont reçu une première passe de correction.
- Le dépôt reste un dossier de conception et des prototypes : il ne contient pas encore un projet Godot assemblé avec `project.godot`, scènes jouables et assets finaux. Voir le rapport d'audit pour les vrais points restants.
