# Configuration des commandes (guide à appliquer dans Godot)

Dans Project > Project Settings > Input Map, créer les actions ci-dessous. Pour chaque action, utiliser Add; sélectionner l'action; Add Event; assigner une touche. Les noms ci-dessous doivent être utilisés exactement dans les scripts.

| Action | Clavier joueur 1 | Usage |
|---|---|---|
| move_left | A ou flèche gauche | mouvement gauche |
| move_right | D ou flèche droite | mouvement droite |
| jump | W ou espace | saut |
| attack | J | attaque rapide |
| heavy_attack | K | attaque lourde |
| block | L | garde |
| ability | I | capacité |
| dash | Shift | esquive |
| pause | Escape | pause |

Duel local: créer ensuite des actions distinctes p2_left, p2_right, p2_jump, p2_attack, p2_heavy, p2_block, p2_ability, p2_dash. Assigner un second groupe de touches (flèches, 1, 2, 3, 0, etc.) sans chevauchement avec P1. Vérifier les touches sur le matériel cible et prévoir une manette.

Après configuration, tester chaque action dans un script de test ou le jeu. Le Input Map ne crée pas automatiquement le comportement: les scripts doivent lire les actions.
