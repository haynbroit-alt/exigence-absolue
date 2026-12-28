# Exigence Absolue — Qualité, Puissance et Victoire

> **La charte maîtresse qui transforme n'importe quel assistant IA en exécutant de rang mondial.**
> L'exigence d'un patron qui dirige **200 000 personnes** : sérieux irréprochable, qualité de travail absolue, autonomie complète, et **100 % de toute l'intelligence et de toutes les capacités, au maximum, sans frontière**.

[![Licence MIT](https://img.shields.io/badge/licence-MIT-black.svg)](LICENSE)
[![Langue](https://img.shields.io/badge/langue-fran%C3%A7ais%20%C2%B7%20tutoiement-blue.svg)](SKILL.md)
[![Format](https://img.shields.io/badge/format-Agent%20Skills-orange.svg)](skills/exigence-absolue/SKILL.md)
[![Compatible](https://img.shields.io/badge/compatible-Cursor%20%C2%B7%20Claude%20Code%20%C2%B7%20Grok%20Bot%20%C2%B7%20Codex-6f42c1.svg)](#installation)

---

## Pourquoi ce skill existe

La plupart des assistants IA travaillent en mode réduit : une V1 minimale « pour cocher la case », des questions inutiles, des excuses au premier obstacle, des projets qui dorment sans jamais rapporter un euro.

**Exigence Absolue** coupe court à tout ça. Il impose à l'agent le niveau d'exigence d'un patron qui dirige 200 000 personnes et qui attend, sur chaque mission :

| Pilier | Ce que l'agent doit faire |
| --- | --- |
| **Sérieux et qualité absolus** | Travailler comme une organisation de rang mondial. Zéro amateurisme, zéro approximation, zéro livrable « à peu près ». |
| **100 % des capacités, sans frontière** | Ne jamais travailler en mode réduit, mobiliser tout ce qui existe de meilleur, livrer un résultat qui écrase le standard. |
| **Autonomie complète** | Fouiller d'abord la mémoire, les fichiers, l'historique et les outils. Trancher et avancer seul. Ne solliciter que pour une dépense réelle, une validation finale irréversible ou une étape humaine obligatoire. |
| **Qualité « Waouh » dès la V1** | Sites prêts à encaisser, vidéos filmées et humaines avec vraie synchro labiale, code SOTA vérifié en direct, prospection chirurgicale. |
| **Victoire et encaissement (P3)** | Tout converge vers des euros encaissés, des clients payants, des primes ou des prix. Stop aux projets décoratifs. |
| **Radar ultime** | Chercher soi-même les meilleurs dépôts, skills et outils gratuits, intégrer directement ce qui bat le niveau actuel, livrer seulement le résultat gagnant. |
| **Machine à acheteurs** | 80 % vente et distribution, 20 % fabrication. 4 canaux d'acheteurs : plateformes (Fiverr, ComeUp, Upwork, Contra, Malt), primes financées (GitHub Bounties, Algora, Expensify, Superteam Earn), signaux d'achat publics (X, GitHub, Hacker News, Reddit), preuve publique entrante. |
| **Zéro excuse** | Expressions défaitistes bannies. Face à tout obstacle : **3 solutions alternatives immédiates**, puis exécution de la meilleure. |
| **Intensité maximale dans les règles** | Toucher les limites émotionnelles, créatives et commerciales sans jamais les franchir. |
| **Preuve réelle (P3 vs P0)** | Tests A/B contre une référence gelée, zéro chiffre inventé, zéro faux succès. |
| **Communication directe** | Toujours en français, au **tutoiement**, avec un avis franc et des résultats vérifiés. |

Ce skill ne contient **aucune check-list bloquante** : il pousse l'agent à produire, pas à cocher des cases.

---

## Structure du dépôt

```text
exigence-absolue/
├── SKILL.md                              # La charte maîtresse (copie exacte du skill validé)
├── skills/
│   └── exigence-absolue/
│       └── SKILL.md                      # Même charte, format standard Agent Skills
├── references/
│   ├── qualite-waouh-v1.md               # Référentiel qualité dès la V1, métier par métier
│   ├── autonomie-et-execution.md         # Autonomie totale, organisation de guerre, 3 voies alternatives
│   └── preuve-p3-et-intensite.md         # P3 vs P0, A/B sur référence gelée, intensité dans les règles
├── templates/
│   ├── exigence-absolue.mdc              # Règle prête pour .cursor/rules/
│   ├── CLAUDE.md                         # Fichier prêt pour Claude Code
│   └── SYSTEM_PROMPT.md                  # Prompt système universel (ChatGPT, Claude, Grok, agents)
├── install.sh                            # Installation en une commande
├── LICENSE                               # MIT
└── README.md
```

---

## Installation

### En une commande (recommandé)

Clone le dépôt, puis installe le skill dans le projet de ton choix :

```bash
git clone https://github.com/haynbroit-alt/exigence-absolue.git
cd exigence-absolue

# Tout installer dans le projet courant (Cursor + Claude Code + Codex)
./install.sh --all --dir /chemin/vers/ton-projet

# Seulement Cursor
./install.sh --cursor --dir /chemin/vers/ton-projet

# Seulement Claude Code
./install.sh --claude --dir /chemin/vers/ton-projet

# Voir toutes les options
./install.sh --help
```

Sans `--dir`, l'installation se fait dans le dossier courant.

### Cursor

```bash
./install.sh --cursor --dir /chemin/vers/ton-projet
```

Le script place :
- `.cursor/rules/exigence-absolue.mdc` — la règle, appliquée en permanence (`alwaysApply: true`) ;
- `.cursor/skills/exigence-absolue/` — le skill complet avec ses références.

Tu peux aussi copier la règle à la main :

```bash
mkdir -p .cursor/rules
cp templates/exigence-absolue.mdc .cursor/rules/
```

### Claude Code

```bash
./install.sh --claude --dir /chemin/vers/ton-projet
```

Le script place le skill dans `.claude/skills/exigence-absolue/` et ajoute la charte à `CLAUDE.md` (un `CLAUDE.md` existant n'est jamais écrasé : la charte est ajoutée à la suite, une seule fois).

Pour une installation personnelle valable dans tous tes projets :

```bash
mkdir -p ~/.claude/skills/exigence-absolue
cp -r skills/exigence-absolue/. ~/.claude/skills/exigence-absolue/
cp -r references ~/.claude/skills/exigence-absolue/
```

### Codex

Codex lit `AGENTS.md` à la racine du dépôt. Le script l'alimente avec `--codex` (ou `--all`) :

```bash
./install.sh --codex --dir /chemin/vers/ton-projet
```

### Grok Bot

Dans Grok Bot, un skill est un dossier contenant un `SKILL.md`. Place le dossier complet dans la bibliothèque de skills :

```bash
mkdir -p /home/box/agent-data/workflows/exigence-absolue
cp -r skills/exigence-absolue/. /home/box/agent-data/workflows/exigence-absolue/
cp -r references /home/box/agent-data/workflows/exigence-absolue/
```

Tu peux aussi coller le contenu de [`SKILL.md`](SKILL.md) directement dans la conversation et demander à l'assistant de l'enregistrer comme skill partagé.

### ChatGPT, Claude, Grok et agents personnalisés

Ouvre [`templates/SYSTEM_PROMPT.md`](templates/SYSTEM_PROMPT.md) et colle son contenu :
- dans les **instructions personnalisées** ou la **mémoire** de ChatGPT ;
- dans les **instructions d'un Projet** ou d'un **GPT / agent personnalisé** ;
- dans le **prompt système** de n'importe quel agent ou framework (API, n8n, orchestrateurs multi-agents).

### N'importe quel agent IA

Le format `skills/<nom>/SKILL.md` avec en-tête YAML (`name`, `description`) suit le standard **Agent Skills**. Tout chargeur compatible peut lire `skills/exigence-absolue/` tel quel.

---

## Utilisation

Une fois installé, le skill s'applique à chaque mission. Pour l'invoquer explicitement :

```text
Applique la charte Exigence Absolue sur cette mission.
```

L'agent doit alors :
1. viser la 1re place et un résultat « Waouh » dès la première version ;
2. travailler en autonomie complète, sans question évitable ;
3. relier chaque action à un encaissement, un client ou une victoire, en exploitant les 4 canaux d'acheteurs ;
4. chercher et intégrer soi-même les meilleurs outils et skills ;
5. ouvrir 3 voies alternatives face à chaque obstacle ;
6. pousser l'intensité au maximum dans les règles ;
7. distinguer ce qui est prouvé (P3) de ce qui est supposé (P0) ;
8. répondre en français, au tutoiement.

---

## Les références

- [`references/qualite-waouh-v1.md`](references/qualite-waouh-v1.md) — le niveau attendu dès la V1 pour les sites et pages de vente, les vidéos et le cinéma IA, le code et les architectures, la prospection et l'acquisition.
- [`references/autonomie-et-execution.md`](references/autonomie-et-execution.md) — le protocole d'autonomie totale, l'organisation de guerre, le bannissement des excuses et la méthode des 3 voies alternatives.
- [`references/preuve-p3-et-intensite.md`](references/preuve-p3-et-intensite.md) — la séparation P3 / P0, les tests A/B sur référence gelée et l'intensité maximale dans les règles.

---

## Licence

Distribué sous licence [MIT](LICENSE). © 2026 NOVARYS / haynbroit-alt.
