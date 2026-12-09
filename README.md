# Skills Finari : `finary-tool-builder`

Un skill Claude pour concevoir et construire des outils (tableau de bord, calculateur, workflow HubSpot, script, page) adaptés au business D2C de **Finary** (souvent écrit « Finari » dans l'atelier).

Il vient de l'atelier **Speak & Launch — CRM & Relation client · HubSpot**. Au lieu de repartir de zéro à chaque demande, Claude connaît déjà le client Finary, son funnel AARRR, son moment « aha », sa queen metric et ses trois fuites de revenu. Il construit donc des outils qui font bouger les bons chiffres.

## Ce que fait le skill

Quand tu demandes à Claude un outil pour Finary, le skill lui fait suivre toujours la même démarche :

| Étape | Ce que Claude fait |
|---|---|
| 0. Les 4 questions | Pour qui et quelle décision ? Quel chiffre doit bouger ? Quelles données ? Comment sait-on que ça marche ? |
| 1. Cadrer | Identifie l'utilisateur de l'outil (CEO, growth, support, CRM, client final) et la décision à aider. |
| 2. Rattacher à l'AARRR | Dit quelle étape l'outil sert et quelle métrique il fait bouger. S'il ne touche ni la queen metric ni une fuite, il le dit et propose un recadrage. |
| 3. Définir les données | Liste les champs (propriétés HubSpot, données produit) et signale ceux qui manquent. |
| 4. Construire | Livre la plus petite version utile : un artefact, un fichier, un workflow pas à pas, un script. |
| 5. Mesurer | Termine par la métrique de succès, sa valeur de départ et la fréquence de suivi. |

Règles que Claude respecte : français simple, chiffres avec unité et source, aucune donnée client inventée (données d'exemple étiquetées), cadre AMF et RGPD, chiffres non sourcés marqués « hypothèse ».

## Contenu du dépôt

```
finary-tool-builder/
  SKILL.md                                 le skill lui-même (le seul fichier à installer)
contexte/
  01-fiche-aarrr.md                        le business Finary sur une page
  02-questions-entretien.md                les 8 questions d'entretien et leurs réponses estimées
  03-4-questions-avant-de-construire.md    le modèle à remplir avant de construire, avec un exemple
  04-analyse-client-d2c-complete.md        l'analyse client D2C complète (personas, funnel, rétention, churn, pitch, guide d'entretien de 14 questions)
  05-objectif-conversion-8-a-12.md         l'analyse de l'objectif 2027 : passer de 8 % à 12 % d'utilisateurs payants
  06-modele-donnees-crm.md                 le modèle de données du CRM sur une page (exercice du jour 2)
atelier/
  jour-1/
    CRM-for-Revenue-Jour1-slides.pdf       les slides du jour 1 « CRM for Revenue » (57 pages)
    Recap-J1-Finary.pdf                    le récap du jour 1 pour Finary (2 pages)
  jour-2/
    CRM-for-Revenue-Jour2-Build-your-own-CRM.pdf   l'exercice du jour 2 (3 pages)
    modele-donnees-crm-finary.html                 le modèle de données Finary, version visuelle à ouvrir dans un navigateur
  jour-3/
    agent-3-acquisition/                   l'agent externe (leads haut patrimoine via LinkedIn Ads) : brief, 10 cas de test, instructions, SQL
```

**Pour comprendre Finary en profondeur, commence par [l'analyse client D2C complète](contexte/04-analyse-client-d2c-complete.md)** : qui est le client, comment il arrive, pourquoi il reste, pourquoi il part, quelle métrique suivre, le pitch de 2 minutes et la défense de la métrique. La [fiche AARRR](contexte/01-fiche-aarrr.md) en est le résumé sur une page.

Le support de cours est dans `atelier/` : les [slides du jour 1 « CRM for Revenue »](atelier/jour-1/CRM-for-Revenue-Jour1-slides.pdf) et le [récap du jour 1 pour Finary](atelier/jour-1/Recap-J1-Finary.pdf) (l'entreprise en 5 lignes, le pari 8 % → 12 %, les fiches mémo). L'[analyse de l'objectif 8 % → 12 %](contexte/05-objectif-conversion-8-a-12.md) répond aux questions de ce récap. Le [modèle de données du CRM](contexte/06-modele-donnees-crm.md) est le rendu de l'exercice du jour 2 : cinq objets, 38 champs, chacun relié à une question du CEO.

Le dossier `contexte/` n'est pas lu par le skill. Il sert aux humains : comprendre d'où viennent les chiffres et les choix du skill, et préparer les entretiens.

## Installer le skill

### Sur claude.ai (web, desktop)

1. Télécharge le dossier `finary-tool-builder/` et compresse-le en `finary-tool-builder.zip` (le zip doit contenir le dossier, avec `SKILL.md` dedans).
2. Dans claude.ai, va dans **Paramètres → Capacités → Skills** (le nom du menu peut varier) et clique sur **Importer un skill**.
3. Choisis le zip. Le skill apparaît dans la liste ; vérifie qu'il est activé.

### Sur Claude Code

Pour toi seul, sur tous tes projets :

```bash
git clone https://github.com/hlebrun-hash/skills_finari.git
mkdir -p ~/.claude/skills
cp -r skills_finari/finary-tool-builder ~/.claude/skills/
```

Pour toute l'équipe d'un projet (le skill est versionné avec le code) :

```bash
mkdir -p .claude/skills
cp -r chemin/vers/skills_finari/finary-tool-builder .claude/skills/
git add .claude/skills/finary-tool-builder && git commit -m "Ajoute le skill finary-tool-builder"
```

Relance Claude Code : le skill est chargé automatiquement quand ta demande correspond à sa description. Tu peux aussi l'appeler directement avec `/finary-tool-builder`.

## Exemples de demandes

- « Construis le tableau de bord du lundi du CEO de Finary : queen metric et les 3 fuites. »
- « Conçois un workflow HubSpot qui alerte le support quand un abonné payant a une synchro cassée depuis 7 jours. »
- « Écris la séquence e-mail J1 à J14 de l'essai Plus pour amener l'utilisateur à 3 comptes connectés. »
- « Fais un calculateur "combien tu paies de frais" pour une page SEO. »
- « Propose un score "suivi → investi" dans HubSpot pour cibler Finary Life. »
- « Prépare un script qui exporte les contacts HubSpot en fin d'essai sans 3e compte connecté. »

Astuce : dis qui utilisera l'outil et quelle décision il doit prendre. Sinon Claude te posera la question (étape 0).

## Ce qu'il faut savoir avant de s'en servir

- **Les chiffres sont publics et datés** (2025-2026, vérifiés le 7 décembre 2026). Tout ce qui est marqué « hypothèse » est une estimation à confirmer avec les données HubSpot et produit.
- **Deux choix restent ouverts** : la queen metric retenue est « utilisateurs actifs hebdo avec un portefeuille sain » ; l'alternative défendable est « collecte nette hebdomadaire ». Le seuil du moment aha (3 comptes connectés) est aussi à calibrer. Voir `contexte/01-fiche-aarrr.md`.
- **Pas de vraies données client** dans ce dépôt ni dans les sorties du skill.

## Contribuer

1. Crée une branche : `git checkout -b ma-modif`.
2. Modifie `finary-tool-builder/SKILL.md` ou un fichier de `contexte/`.
3. Si un chiffre change, mets à jour la fiche AARRR **et** le SKILL.md, avec la source et la date. Un chiffre sans source porte la mention « hypothèse ».
4. Garde le SKILL.md court (moins d'une page) : le détail va dans `contexte/`.
5. Teste : installe ta version, lance 2 ou 3 demandes de la liste ci-dessus et vérifie que Claude suit bien les étapes 0 à 5.
6. Ouvre une pull request qui explique ce qui change et pourquoi.

Une réponse d'entretien a confirmé ou tué une hypothèse ? C'est la contribution la plus utile : remplace l'estimation dans `contexte/02-questions-entretien.md` par le vrai chiffre et sa source (« qui ; quand »).
