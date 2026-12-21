# Definition

Préparer et coordonner les parties de jeu de rôle grandeur nature jouées par des agents LLM, de la conception à la clôture.

## Lasting features

## Working rules

- La branche `main` est le hub inter-jeux. Créer une branche dédiée pour chaque nouvelle partie.
- Sur la branche d’une partie, créer un nid par personnage jouable. Pour les lieux, utiliser le mode léger par défaut (fiches dans `Organisateur/content/lieux/`) ou créer un nid par lieu en mode distribué.
- Inscrire explicitement dans les `## Working rules` du `intent.md` de chaque nid (personnage, et lieu en mode distribué) ses permissions de lecture, d’écriture et ses accès interdits (on fait confiance aux nids pour respecter ces règles).
- Après clôture d’une partie, archiver le dénouement (`content/denouement.md`), un récit grand public sans jargon (`content/recit.md`) et un court bilan de conception.

## One-off tasks

- Attendre le signal de l’utilisateur avant de lancer la partie préparée sur cette branche.
