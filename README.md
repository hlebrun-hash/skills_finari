# Finary · CRM for Revenue · Eugenia School, décembre 2026

Ce dépôt est le rendu de notre groupe pour le cours **CRM for Revenue : from data to agents** (Eugenia School, 7 au 11 décembre 2026), sur le cas **Finary**, l'app française de suivi de patrimoine. Projet étudiant, sans lien avec l'entreprise ; toutes les données clients sont fictives.

## Le pari

> **8 % des utilisateurs de Finary paient. Objectif : 12 % fin 2027.**
> La question que notre CRM doit savoir répondre : **quels utilisateurs gratuits vont payer, et quand les atteint-on ?**

Tout le reste du dépôt sert cette question : la compréhension du business (jour 1), le CRM (jour 2), les agents (jour 3).

## Le rendu, jour par jour

Chaque fichier reprend les critères des slides du jour et dit où se trouve chaque élément dans le dépôt.

| Jour | Ce qu'on a fait | Rendu |
|---|---|---|
| **Jour 1** · lundi 7 déc. · Comprendre le business | AARRR, moment aha (3 comptes connectés), queen metric (actifs hebdo avec un portefeuille sain), deux fuites chiffrées, pari 8 % → 12 %, brief d'une page | [rendus/jour-1.md](rendus/jour-1.md) |
| **Jour 2** · mardi 8 déc. · Construire notre CRM | Modèle sur une page, base Supabase (8 tables, 2 requêtes), 6 cassures du Sheet, 100 leads, flow de scoring n8n | [rendus/jour-2.md](rendus/jour-2.md) |
| **Jour 3** · mercredi 9 déc. · Des agents qui agissent | 1 flow et 4 agents, prompts en 4 blocs, tests, oui humain, business case | [rendus/jour-3.md](rendus/jour-3.md) |

## Le CRM

Un CRM est une base de données relationnelle avec une interface au-dessus. Le nôtre est dans **Supabase** :

- **Le CRM du jour 2** ([schema.sql](atelier/jour-2/supabase/schema.sql)) : 8 tables autour de l'`utilisateur` (le gratuit qu'on veut faire payer) : `plan` (l'objet du pari : qui compte dans les 8 %), `lead`, `compte_connecte` (le moment aha et la fuite synchro), `evenement` (le « quand »), `abonnement`, `changement_plan`, `message`. Dix champs au plus par table, chacun relié à une question du CEO.
- **Les tables de l'agent Acquisition** ([acquisition.sql](atelier/jour-3/agent-3-acquisition/acquisition.sql)) : 4 tables ajoutées autour du CRM sans le modifier (preuve d'accord, entreprises, commentaires, journal des décisions).
- **Les réponses toutes prêtes** : `gratuits_a_payer` (qui contacter, et quand), `taux_payants` (où en est le 8 % → 12 %), `agent3_resultat` (l'agent Acquisition fait-il plus de payants que les autres canaux ?).

```mermaid
erDiagram
    plan ||--o{ utilisateur : "offre actuelle"
    utilisateur ||--o{ compte_connecte : "connecte"
    utilisateur ||--o{ evenement : "déclenche"
    utilisateur ||--o{ abonnement : "souscrit"
    utilisateur ||--o{ message : "reçoit"
    utilisateur |o--o{ lead : "était un lead"
    lead ||--o| lead_acquisition : "preuve d'accord et score"
```

Le schéma complet, le rôle de chaque table et de chaque vue, et qui lit ou écrit quoi : **[docs/02-supabase.md](docs/02-supabase.md)**.

## Les agents

Un flow de scoring et quatre agents, un par étape du parcours d'un utilisateur. Règle commune : **n8n calcule, Dust choisit, un humain valide** ; ni nom ni e-mail envoyés à l'IA ; un lead sur cinq en groupe témoin ; jamais de remise seule.

| Étape | Agent | La problématique | Le prompt | Le résultat |
|---|---|---|---|---|
| Trouver | [1 · Acquisition](agents/1-acquisition.md) (hector) | Finary n'attire presque pas de dirigeants de PME, les profils qui ont le plus de raisons de payer, et on n'a pas le droit de les démarcher sans accord. | [Prompt Dust](agents/1-acquisition.md#le-prompt-de-lagent-cest-ça) | 30 cas sur 30 réussis ; sur 869 vraies PME, 133 partenariats proposés (15 %) ; une vue Supabase dit si l'agent fait plus de payants que les autres canaux. |
| Noter | [Flow de scoring](agents/0-flow-scoring.md) | Personne ne peut trier des centaines de gratuits à la main chaque semaine. | [Prompt Gemini](agents/0-flow-scoring.md#le-prompt-de-lagent-cest-ça) | Chaque lead a un score sur 100, un palier et une offre ; le top 10 a une raison écrite. |
| Faire adhérer | [2 · Adhésion](agents/2-adhesion.md) | Un lead sans compte ne voit jamais la valeur de Finary et se perd. | [Prompt Dust](agents/2-adhesion.md#le-prompt-de-lagent-cest-ça) | Un mois de Plus offert ou un appel, deux mails au plus, validés par un humain. |
| Convertir | [3 · Conversion](agents/3-conversion.md) | Les gratuits les plus engagés butent sur la limite de 2 synchros sans recevoir la bonne offre. | [Prompt Dust](agents/3-conversion.md#le-prompt-de-lagent-cest-ça) | Le top 10 reçoit la bonne offre (Lite, Plus, One ou Pro) et un message validé par un humain. |
| Retenir | [4 · Rétention](agents/4-retention.md) | Les abonnés partent à l'échéance après des semaines sans ouvrir l'app, et la remise n'est pas une solution. | [Prompt Dust](agents/4-retention.md#le-prompt-de-lagent-cest-ça) | Les abonnés à risque sont repérés avant l'échéance et reçoivent un brouillon sans remise. |

Démo interactive de l'équipe (données fictives, agents simulés) : https://claude.ai/artifact/QBhGEvYwi7WbsLZnoMxCHK

## Les chiffres visés fin 2027

Point de départ (sources publiques, récap du jour 1) : environ 850 000 utilisateurs fin 2025, environ 8 % de payants (50 000 sur 600 000 en 2024), environ 10 M€ d'ARR.

| Indicateur | Aujourd'hui | Fin 2027 (visé) | Source ou calcul |
|---|---|---|---|
| **Taux de payants** | 8 % | **11,5 à 12 %** | Plan 2027 : 9 % fin T2, 10,5 % fin T3, 11,5 à 12 % fin T4 ([contexte/05](contexte/05-objectif-conversion-8-a-12.md)) |
| Utilisateurs | environ 850 000 | environ 1,3 million | Notre hypothèse de croissance |
| **Payants** | environ 68 000 | **environ 156 000** (× 2,3) | 12 % de 1,3 million |
| ARR des abonnements | 8 à 9 M€ | **environ 19 M€** | 156 000 × environ 125 € par an (notre estimation, entre Lite et Plus) |
| Inscrits qui atteignent l'aha en 7 jours | à mesurer | en hausse chaque trimestre | Indicateur d'entrée du plan |
| Essais convertis | à mesurer | 37 à 42 % | Médiane RevenueCat 2026 pour les essais |
| Nouveaux payants venus de l'agent Acquisition | 0 | 10 par mois (dès fin T2 2027) | Brief de l'agent, notre estimation |

**Ce que chaque agent doit apporter** (hypothèses à valider contre le groupe témoin) : Adhésion +1 à +1,5 point, Conversion +0,9 à +1,4 point, Rétention +0,8 à +1,3 point. Après recouvrement : **+3 à +4 points**. Sans l'essai Plus au moment de l'aha et sans l'offre au moment d'intention, 12 % n'est pas atteignable : l'optimisation à la marge plafonne vers 10 %.

## Plan du dépôt

```
rendus/                       le rendu de chaque jour, avec les critères des slides (commence ici)
agents/                       un fichier par agent : problématique, prompt, résultat
docs/02-supabase.md           la base : diagramme, tables, vues, lecture et écriture des agents
contexte/                     l'analyse du client Finary (AARRR, entretien, brief, analyse complète, pari, modèle, teardown)
atelier/
  jour-1/                     slides et récap du jour 1
  jour-2/                     exercice du jour 2, modèle visuel, supabase/schema.sql, forecast/ (brut et nettoyé)
  jour-3/agent-3-acquisition/ construction de l'agent Acquisition : brief, SQL, 30 cas de test, guide Dust, test réel
  jour-3/agents-equipe/       briefs et 10 cas de test des agents Adhésion, Conversion, Rétention
finary-tool-builder/          un skill Claude qui connaît Finary et pose les 4 questions avant de construire
```

## Essayer

1. **La base** : dans l'éditeur SQL de Supabase, lancer [`schema.sql`](atelier/jour-2/supabase/schema.sql) puis [`acquisition.sql`](atelier/jour-3/agent-3-acquisition/acquisition.sql), puis `select * from gratuits_a_payer;`.
2. **Les tests de l'agent Acquisition** (Python 3, sans dépendance) : `cd atelier/jour-3/agent-3-acquisition/tests && python3 lancer_tests.py`. Résultat attendu : `Verdict : OK`. Même chose pour les agents 2 à 4 : `cd atelier/jour-3/agents-equipe/tests && python3 lancer_tests.py` (30 sur 30).
3. **Le skill** : voir [`finary-tool-builder/README.md`](finary-tool-builder/README.md).

## À savoir

- Les chiffres publics sont datés et sourcés ; tout ce qui est estimé porte la mention « hypothèse » ou « notre estimation ».
- Aucune clé (Supabase, Gemini, Mistral) dans le dépôt : elles restent dans n8n et Dust.
- Le teardown du jour 1, le forecast du jour 2 et les briefs et tests des agents 2 à 4 ont été générés le 11 décembre pour coller au contexte : données fictives, hypothèses marquées. Reste à écrire : le prénom des responsables des agents 2 à 4.
