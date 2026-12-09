# Finary · Atelier Speak & Launch, CRM & Relation client

Ce dépôt rassemble le travail de notre équipe pendant l'atelier **Speak & Launch, CRM & Relation client · HubSpot**, sur le cas **Finary** (souvent écrit « Finari » dans l'atelier), l'app française de suivi de patrimoine.

## Le pari en une phrase

> **8 % des utilisateurs de Finary paient. Objectif : 12 % en 2027.**
> Tout ce qui est ici sert à répondre à une seule question : **quels utilisateurs gratuits vont payer, et quand les atteint-on ?**

## Parcours de lecture (20 minutes)

Lis dans cet ordre. Chaque étape répond à la question laissée ouverte par la précédente.

| # | À lire | Ce que tu y trouves | Temps |
|---|---|---|---|
| 1 | [**Notre démarche, module par module**](docs/01-demarche.md) | Pourquoi on a construit chaque morceau, dans l'ordre : comprendre le client, fixer le pari, modèle de données, Supabase, agents | 6 min |
| 2 | [Finary sur une page](contexte/01-fiche-aarrr.md) | Le funnel AARRR, le moment aha (3 comptes connectés), la queen metric, les 3 fuites de revenu | 3 min |
| 3 | [Le pari 8 % → 12 %](contexte/05-objectif-conversion-8-a-12.md) | Est-ce tenable ? Benchmarks, concurrents, les 5 leviers | 3 min |
| 4 | [Le modèle de données sur une page](contexte/06-modele-donnees-crm.md) | 5 objets, 38 champs, et pour chaque champ la question du CEO | 2 min |
| 5 | [**Comment notre Supabase est organisé**](docs/02-supabase.md) | Le diagramme des tables, pourquoi chaque table et chaque vue, comment les agents lisent et écrivent | 4 min |
| 6 | [L'agent 3 · Acquisition (hector)](atelier/jour-3/agent-3-acquisition/README.md) puis sa [fiche résultat](atelier/jour-3/agent-3-acquisition/fiche-resultat.md) | Le brief signé, les sources autorisées, les actions, les garde-fous, les tests | 2 min |

## Comment tout s'emboîte

```mermaid
flowchart LR
    C["Comprendre Finary<br/>contexte/"] --> P["Pari 8 % → 12 %"]
    P --> M["Modèle de données<br/>jour 2"]
    M --> S[("Supabase<br/>12 tables, 6 vues")]
    S --> N["n8n calcule"]
    N --> D["Dust agit"]
    D --> N
    N --> S
    S --> R["Vues de résultat<br/>taux_payants, agent3_resultat"]
```

**Les 5 agents de l'équipe**, un par étape du parcours client : 3. Acquisition (trouver, **hector**, détaillé ici), 1. Scoring (classer), 2. Conversion (faire payer), 4. Anti-désabonnement (garder), 5. Pilote hebdo (piloter). Les agents 1, 2, 4 et 5 sont cités pour leur rôle ; leur construction est faite par les autres membres de l'équipe.

**Les règles communes** : n8n calcule, Dust agit ; jamais de nom ni d'e-mail envoyés à une IA ; e-mail seulement avec accord ; jamais une remise seule ; chaque agent comparé à un groupe témoin.

## Contenu du dépôt

```
docs/
  01-demarche.md                         la réflexion derrière chaque module (commence ici)
  02-supabase.md                         la base : diagramme, tables, vues, lecture et écriture des agents
contexte/                                l'analyse du client, pour comprendre les choix
  01-fiche-aarrr.md                      Finary sur une page
  02-questions-entretien.md              les questions d'entretien et les réponses estimées
  03-4-questions-avant-de-construire.md  le modèle de brief (4 questions) avant tout outil ou agent
  04-analyse-client-d2c-complete.md      l'analyse client complète (personas, funnel, churn, pitch)
  05-objectif-conversion-8-a-12.md       le pari 8 % → 12 %
  06-modele-donnees-crm.md               le modèle de données sur une page
atelier/
  jour-1/                                slides du cours et récap du jour 1
  jour-2/
    modele-donnees-crm-finary.html       le modèle de données, version visuelle
    supabase/schema.sql                  la base du CRM (8 tables, 2 vues), rejouable
  jour-3/
    agent-3-acquisition/                 l'agent d'hector : brief, instructions Dust, SQL, 28 cas de test
finary-tool-builder/                     un skill Claude qui connaît Finary et pose les 4 questions avant de construire
```

## Essayer en 2 minutes

1. **La base** : dans l'éditeur SQL de Supabase, lance [`schema.sql`](atelier/jour-2/supabase/schema.sql) puis [`acquisition.sql`](atelier/jour-3/agent-3-acquisition/acquisition.sql), puis `select * from gratuits_a_payer;`.
2. **Les tests de l'agent 3** (Python 3, sans dépendance) :
   ```bash
   cd atelier/jour-3/agent-3-acquisition/tests && python3 lancer_tests.py
   ```
   Résultat attendu : tous les cas passent, `Verdict : OK`.
3. **Le skill** : voir [`finary-tool-builder/README.md`](finary-tool-builder/README.md).

## À savoir

- **Chiffres publics et datés** (vérifiés en décembre 2026). Tout ce qui est marqué « hypothèse » est une estimation à confirmer avec les vraies données.
- **Aucune donnée client réelle** : toutes les lignes d'exemple sont fictives (adresses `example.com`).
- **Ce qui reste ouvert** : la définition exacte du taux de payants, les poids des scores, et le test de l'agent 3 avec le vrai modèle d'IA. Détail à la fin de [la démarche](docs/01-demarche.md#ce-qui-reste-ouvert).
