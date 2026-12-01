# Règles de combat et valeurs initiales de prototypage

Valeurs de départ (à équilibrer, elles ne sont pas définitives): santé 100; mouvement 250 px/s; saut -400 px/s; attaque légère 8–12 dégâts; attaque lourde 15–22 dégâts; capacité 20–30 dégâts; durée round 90 s; 2 rounds gagnants. Les valeurs sont placeholders, les capacités et armes devront être ajustées individuellement.

## Etats recommandés
Idle, Move, Jump, Attack, HeavyAttack, Block, Dash, Hurt, Ability, KO. Prévoir un état prioritaire KO; éviter que des actions contradictoires se déclenchent simultanément.

## Dégâts
Déclencher les dégâts seulement sur collision validée d'une hitbox active avec une hurtbox adversaire; filtrer self-hit; limiter hits multiples selon le hit_id et la fenêtre d'attaque. La garde réduit les dégâts selon un paramètre testable. KO déclenche le résultat du match.

## Feedback
Impact visuel, son court, léger recul et UI. Les effets ne doivent pas obscurcir les combattants. Les fenêtres d'attaque doivent être liées à l'animation ou à un timer contrôlé.
