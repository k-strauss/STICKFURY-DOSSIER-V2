# STICKFURY-DOSSIER-V2

## Dossier V2 ajouté
Les guides de référence, étapes 01 à 30, scripts GDScript de départ, tests, références artistiques et notes d'export sont disponibles dans les dossiers du dépôt. Les documents sont en Markdown pour lecture et conversion/import dans Word ou Google Docs. Les scripts sont des prototypes à intégrer et tester, pas un jeu complet validé.


## Guides techniques complémentaires
- `00_GUIDE/CONFIGURATION_INPUTS.md`: Input Map et contrôles clavier/local.
- `00_GUIDE/SCENES_DETAIL.md`: structures de scènes recommandées.
- `00_GUIDE/COMBAT_RULES.md`: règles et valeurs de prototype.
- `03_ASSETS/CHARACTER_ASSET_GUIDE.md`: production de sprites et animations.
- `03_ASSETS/ARENA_ASSET_GUIDE.md`: conception des arènes.
- `01_ETAPES/Etape_01.md` à `Etape_30.md`: guides enrichis avec instructions supplémentaires.

**Important:** ces instructions documentent le processus de construction, mais certains systèmes nécessitent encore un assemblage, des scripts complémentaires, des assets et des tests réels dans Godot. Aucune build jouable n'est certifiée par ce dépôt à ce stade.


## Documents ajoutés – compléments V2
- `00_GUIDE/ARCHITECTURE_ET_INTEGRATION.md`
- `01_DOCUMENTATION/ROSTER_12_COMBATTANTS.md`
- `01_DOCUMENTATION/ARENAS_8.md`
- `01_DOCUMENTATION/ARMES_10.md`
- `01_DOCUMENTATION/UX_MENUS.md`
- `01_DOCUMENTATION/TESTS_COMPLETS.md`
- `01_DOCUMENTATION/EXPORT_PUBLICATION.md`
- `03_ASSETS/PLAN_PRODUCTION.md`
- `04_CODE/README_IMPLEMENTATION.md`

Ces compléments détaillent le contenu envisagé, l'ordre d'intégration, la planification des ressources et les tests. Ils restent des guides/prototypes, et non une preuve d'un jeu complet fonctionnel.


## Index étendu
### Documentation
- Profils combattants : `01_DOCUMENTATION/PROFILS_COMBATTANTS.md`
- Modes : `01_DOCUMENTATION/MODES_JEU.md`
- Arenas : `01_DOCUMENTATION/ARENAS_8.md`
- Armes : `01_DOCUMENTATION/ARMES_10.md`
- UX : `01_DOCUMENTATION/UX_MENUS.md`
- Contrôles : `01_DOCUMENTATION/CONTROLES.md`
- Ordre de montage : `01_DOCUMENTATION/ORDRE_ASSEMBLAGE.md`
- Tests : `01_DOCUMENTATION/TESTS_COMPLETS.md`
- Définition de fin : `01_DOCUMENTATION/DEFINITION_FINIE.md`
- Export : `01_DOCUMENTATION/EXPORT_PUBLICATION.md`
### Guides
- Architecture : `00_GUIDE/ARCHITECTURE_ET_INTEGRATION.md`
- Input Map : `00_GUIDE/INPUT_MAP_DETAIL.md`
- Débogage : `00_GUIDE/PROCEDURE_DEBUG.md`
- Android : `00_GUIDE/ANDROID_ADAPTATION.md`
- Recettes scènes : `04_CODE/SCENE_BUILD_RECIPES.md`
- Checklist setup : `04_CODE/PROJECT_SETUP_CHECKLIST.md`
### Code supplémentaire
- Fighter, états et input, bot et état du bot, arena, attack/combo/hitbox/hurtbox/damage/guard/round, abilities, weapons, modes, progression, sauvegarde, menu/HUD/pause, contrôles mobile, effets/audio.
### Assets
- Plan de production : `03_ASSETS/PLAN_PRODUCTION.md`
- Liste animations : `03_ASSETS/ANIMATION_LIST.md`
- Registre : `03_ASSETS/REGISTRE_ASSETS_TEMPLATE.md`

**Statut honnête :** le dossier décrit et fournit des prototypes de nombreux systèmes, mais les scènes doivent être assemblées dans Godot, les scripts validés ensemble, les assets réalisés/ajoutés, puis tests et exports effectués. Le dépôt ne contient pas encore un jeu assemblé et certifié jouable.


## Schémas visuels (nouveau)
- Arborescence du projet : `00_GUIDE/SCHEMAS_ARBORESCENCE.md`
- Arbres détaillés des scènes Godot : `00_GUIDE/SCHEMAS_SCENES.md`
- Flux logique du combat : `00_GUIDE/SCHEMA_COMBAT.md`
- Navigation entre écrans : `00_GUIDE/SCHEMA_NAVIGATION.md`

## Export LibreOffice / Word (DOCX)
Le dépôt contient maintenant un convertisseur automatique. Il transforme tous les fichiers Markdown de documentation (`.md`) en documents DOCX en conservant titres, listes, tableaux et blocs de code. Les fichiers sources de code (`.gd`), scènes, images et sons ne sont pas convertis en DOCX car ce ne sont pas des documents de traitement de texte.
- Script : `tools/convert_markdown_to_docx.py`
- Workflow : `.github/workflows/convert-docx.yml`
- Après l'exécution du workflow GitHub Actions, récupérer l'artefact **STICKFURY-DOCX-LibreOffice** dans l'onglet Actions. L'archive contient un DOCX par fichier Markdown, avec les dossiers d'origine.
