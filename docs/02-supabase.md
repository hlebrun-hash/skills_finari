# Comment notre Supabase est organisé

Ce document explique la base de données de l'équipe : ce qu'il y a dedans, comment les tables sont reliées, pourquoi chaque table et chaque vue existe, et comment les agents lisent et écrivent dedans.

Tout part d'une seule question, celle du pari de l'atelier :

> **8 % des utilisateurs de Finary paient. Objectif : 12 % en 2027.**
> **Quels utilisateurs gratuits vont payer, et quand les atteint-on ?**

Une table qui n'aide pas à répondre à cette question n'a rien à faire dans la base.

## 1. Deux fichiers, deux couches

| Fichier | Couche | Ce qu'il crée | Quand le lancer |
|---|---|---|---|
| [`atelier/jour-2/supabase/schema.sql`](../atelier/jour-2/supabase/schema.sql) | **Le CRM** (jour 2) | 8 tables, 2 vues, 18 listes de choix, 5 lignes d'exemple par table | En premier |
| [`atelier/jour-3/agent-3-acquisition/acquisition.sql`](../atelier/jour-3/agent-3-acquisition/acquisition.sql) | **L'agent 3** (jour 3) | 4 tables, 4 vues, 1 fonction de score | Après `schema.sql` |

On a gardé deux fichiers exprès : l'agent 3 **ajoute** des tables autour du CRM sans en modifier une seule. Si l'agent est abandonné, on supprime ses tables et le CRM reste intact.

Les deux fichiers ont été rejoués de bout en bout sur PostgreSQL 16 (la base de Supabase) le 9 décembre 2026 : 12 tables et 6 vues créées, sans erreur.

> **Attention :** `schema.sql` est rejouable, il efface puis recrée tout. Si tu le relances, relance aussi `acquisition.sql` juste après (les liens entre les deux couches sont supprimés au passage).

## 2. Le diagramme

GitHub affiche ce diagramme directement. Les tables de l'agent 3 sont celles dont le nom commence par `lead_acquisition`, `entreprise_cible`, `commentaire_social` et `action_acquisition`.

```mermaid
erDiagram
    plan ||--o{ utilisateur : "offre actuelle"
    plan ||--o{ abonnement : "offre souscrite"
    plan ||--o{ changement_plan : "ancien et nouveau plan"
    utilisateur ||--o{ compte_connecte : "connecte"
    utilisateur ||--o{ evenement : "déclenche"
    utilisateur ||--o{ abonnement : "souscrit"
    utilisateur ||--o{ changement_plan : "change d'offre"
    utilisateur ||--o{ message : "reçoit"
    utilisateur |o--o{ lead : "était un lead"
    abonnement |o--o{ changement_plan : "explique"
    evenement |o--o{ message : "déclenche la relance"
    abonnement |o--o{ message : "relance l'essai"
    lead ||--o| lead_acquisition : "preuve d'accord et score"
    lead |o--o{ commentaire_social : "commentateur devenu lead"
    lead |o--o{ action_acquisition : "décision sur un lead"
    entreprise_cible |o--o{ action_acquisition : "décision sur une entreprise"
    commentaire_social |o--o{ action_acquisition : "décision sur un commentaire"

    plan {
        text code PK "gratuit, lite, plus, pro, one"
        text nom
        boolean payant "compte dans les 8 pourcent"
        numeric prix_annuel
        int synchros_max
        int essai_jours
    }
    utilisateur {
        uuid id_utilisateur PK
        text email UK
        boolean opt_in_marketing
        date date_inscription
        enum canal_acquisition
        enum tranche_patrimoine
        text plan_actuel FK
        date date_derniere_visite
        date date_aha "3e compte connecté"
        int score_propension "0 à 100"
    }
    lead {
        uuid id_lead PK
        text email
        text prenom
        text source
        enum statut
        boolean opt_in_marketing
        text interet
        uuid id_utilisateur FK "rempli à l'inscription"
    }
    compte_connecte {
        uuid id_compte PK
        uuid id_utilisateur FK
        enum type_compte
        text etablissement
        enum statut_synchro "ok, erreur, deconnecte"
        timestamptz date_derniere_synchro_ok
    }
    evenement {
        uuid id_evenement PK
        uuid id_utilisateur FK
        enum type "limite_2_synchros, paywall_vu..."
        enum fonction_visee
        timestamptz date
        enum plateforme
    }
    abonnement {
        uuid id_abonnement PK
        uuid id_utilisateur FK
        text plan FK
        enum etape "essai, payant, perdu, resilie"
        enum origine
        date date_fin_essai
        enum motif_perte
    }
    changement_plan {
        uuid id_changement PK
        uuid id_utilisateur FK
        uuid id_abonnement FK
        text ancien_plan FK
        text nouveau_plan FK
        enum raison
    }
    message {
        uuid id_message PK
        uuid id_utilisateur FK
        uuid id_evenement FK
        uuid id_abonnement FK
        enum canal
        enum sequence
        enum resultat "envoye, ouvert, clique, converti"
    }
    lead_acquisition {
        uuid id_lead_acquisition PK
        uuid id_lead FK "unique"
        text canal_agent "linkedin_ads, commentaire_youtube..."
        text pays "FR BE LU CH DE IT ES MC"
        boolean groupe_temoin
        text texte_consentement
        timestamptz date_consentement
        boolean opposition
        text seniorite
        int score_acquisition
    }
    entreprise_cible {
        text numero_entreprise PK "SIREN, BCE, IDE"
        text pays
        text secteur
        int effectif
        text statut
    }
    commentaire_social {
        text id_commentaire PK
        text plateforme "youtube, instagram, tiktok"
        boolean signal_dirigeant
        boolean signal_patrimoine
        boolean signal_mineur
        int score_commentaire "calculé"
        text action
        uuid id_lead FK
    }
    action_acquisition {
        uuid id_action PK
        uuid id_lead FK
        text numero_entreprise FK
        text id_commentaire FK
        text action "liste fermée A1 à C5"
        text raison
        boolean oui_humain_requis
        text valide_par
    }
```

Le diagramme ne montre que les champs utiles pour comprendre ; la liste complète est dans les fichiers SQL. `enum` veut dire « liste de choix » (un menu déroulant dans Supabase).

Comment lire les liens : `||--o{` veut dire « un à plusieurs » (un utilisateur a plusieurs comptes connectés). `|o--o{` veut dire que le lien est facultatif (un message n'est pas forcément lié à un événement).

## 3. Les choix de structure, et pourquoi

**L'utilisateur au centre.** Finary vend à des particuliers (D2C) : il n'y a pas d'entreprise cliente ni de commercial. L'objet « Contact » du CRM classique devient donc `utilisateur`, et toutes les autres tables pointent vers lui avec `id_utilisateur`. C'est pour ça que chaque table du CRM a cette clé étrangère.

**Le `plan` est une table, pas une liste figée.** Au début, les offres (gratuit, Lite, Plus, Pro, One) étaient une simple liste de choix. On en a fait une table parce que c'est **l'objet du pari** : la colonne `payant` dit si un utilisateur compte dans les 8 % (ou les 12 %). Changer un prix ou ajouter une offre se fait en ajoutant une ligne, sans toucher au schéma.

**Dix champs au plus par table.** C'est la règle de l'exercice du jour 2. Elle nous a forcés à garder seulement les champs qui répondent à une question du CEO (chaque champ et sa question sont dans [`contexte/06-modele-donnees-crm.md`](../contexte/06-modele-donnees-crm.md)). La clé primaire ne compte pas : personne ne la remplit.

**Des identifiants générés, pas l'e-mail.** Chaque table a une clé primaire `id_<table>` générée par Supabase. L'e-mail peut changer, et on ne veut pas l'envoyer partout : c'est aussi ce qui permet aux agents de travailler avec un simple identifiant.

**Le patrimoine en tranches.** On garde « moins de 50 k€ », « 50 à 500 k€ », « plus de 500 k€ » plutôt qu'un montant exact : c'est suffisant pour décider, et moins sensible (RGPD).

**Le `lead` à part de l'`utilisateur`.** Un lead est quelqu'un qui n'est pas encore inscrit (import de 100 leads le jour 2, leads LinkedIn de l'agent 3). Quand il s'inscrit, on remplit `lead.id_utilisateur`. Ce lien est la clé de la mesure de l'agent 3 : il permet de savoir si un payant vient de l'agent ou non. Les colonnes d'import sont en texte libre pour que le CSV passe sans erreur.

**Le filtre de conformité vit dans la base, pas dans l'IA.** La vue `leads_acquisition_contactables` ne laisse passer que les leads qui ont dit oui, sans opposition, avec un accord de moins de 3 ans. L'IA ne voit jamais les autres : elle ne peut donc pas se tromper sur ce point.

## 4. Chaque table, en une ligne

### Le CRM (jour 2)

| Table | Pourquoi elle existe | Question à laquelle elle répond |
|---|---|---|
| `plan` | Les offres et leur prix ; dit qui est payant | Combien paient aujourd'hui ? |
| `utilisateur` | La personne qu'on veut faire payer | Quels gratuits ont le profil d'un futur payant ? |
| `lead` | Le prospect pas encore inscrit | D'où viennent les futurs inscrits ? |
| `compte_connecte` | Les comptes bancaires et d'investissement reliés | Qui a atteint le moment aha (3 comptes) ? Qui a une synchro cassée (fuite n° 1) ? |
| `evenement` | Les signaux d'intention (limite des 2 synchros, paywall vu…) | **Quand** faut-il contacter ? (signal de moins de 48 h) |
| `abonnement` | L'essai ou l'abonnement payant (le « deal » du D2C) | Où perd-on les essais, et pourquoi ? |
| `changement_plan` | L'historique gratuit → Lite → Plus… | Combien de temps entre inscription et paiement ? |
| `message` | Chaque fois qu'on atteint l'utilisateur (e-mail, push, in-app, support) | Quel message a fait payer ? A-t-on répondu au signal à temps ? |

### L'agent 3 (jour 3)

| Table | Pourquoi elle existe | Qui l'écrit |
|---|---|---|
| `lead_acquisition` | Ce que le formulaire LinkedIn nous apprend (pays, séniorité, patrimoine déclaré) et **la preuve de l'accord** (phrase cochée, date, campagne). Une ligne par lead. Porte le score et le groupe témoin. | n8n |
| `entreprise_cible` | Les PME à qui proposer un partenariat. Aucune personne, aucun nom de dirigeant. Garde la catégorie INSEE et l'opposition à la prospection, pour les exclure. | n8n, depuis les registres publics |
| `commentaire_social` | Les commentaires sous les vidéos et posts de Finary. On garde l'identifiant et des signaux vrai/faux, **jamais le pseudo ni le texte**. Le score se calcule tout seul. | n8n, depuis les API officielles |
| `action_acquisition` | Le journal de chaque décision de l'agent, avec sa raison et qui a dit oui. Sert à mesurer le taux de réussite et à contrôler. | n8n, avec la réponse de Dust |

## 5. Les vues : les réponses toutes prêtes

Une vue est une requête sauvegardée qu'on lit comme une table (`select * from nom_de_la_vue;`). On les utilise pour que le calcul soit fait une seule fois, au même endroit, et que tout le monde lise le même chiffre.

| Vue | Ce qu'elle répond | Qui la lit |
|---|---|---|
| `taux_payants` | Le taux de payants : payants ÷ actifs des 30 derniers jours. C'est le suivi du 8 % → 12 %. | Le CEO |
| `gratuits_a_payer` | **La question du pari** : les gratuits qu'on a le droit de contacter, classés par score, avec **quand** les contacter (maintenant, cette semaine, attendre un signal, ou réparer la synchro d'abord) | Le flow de scoring et l'agent 3 · Conversion |
| `leads_acquisition_contactables` | Les leads de l'agent 3 qu'on a le droit de contacter | n8n, avant d'appeler Dust |
| `agent3_resultat` | Une seule ligne : taux de payants des nouveaux venus de l'agent contre celui des autres, l'écart, et un verdict (« Trop tôt », « L'agent marche »…) | Le front, le jury |
| `agent3_resultat_mensuel` | Le même chiffre mois par mois, pour une courbe | Le front |
| `agent3_resultat_par_canal` | Le même verdict par canal (LinkedIn, commentaires YouTube, Instagram, TikTok) | hector, pour couper un canal qui ne rapporte rien |
| `agent3_a_traiter` | Ce que l'agent Dust doit traiter : une ligne par lead, entreprise ou commentaire, avec un JSON **anonymisé** (identifiant et signaux, jamais de nom, d'e-mail, de pseudo ni de texte). Les entreprises filiales de groupes ou opposées à la prospection n'y sont pas. | n8n, puis Dust (via le Google Sheet) |

Le score de `gratuits_a_payer` est fait de règles simples (aha en 7 jours +30, limite des 2 synchros +20, paywall vu +15… synchro cassée −30). Les poids sont des **hypothèses** à recaler sur la cohorte 2026.

## 6. Comment les agents lisent et écrivent

La règle de l'équipe : **n8n calcule, Dust agit.** n8n lit et écrit dans Supabase et fait tous les calculs (scores, filtres). Dust (l'IA) reçoit un identifiant et des signaux chiffrés, choisit une action dans une liste fermée, et c'est n8n qui l'exécute. Aucun nom, prénom ni e-mail n'est envoyé à l'IA.

```mermaid
flowchart LR
    S[(Supabase)] -->|lit les vues| N[n8n calcule]
    N -->|id + signaux chiffrés| D[Dust choisit une action]
    D -->|action + raison| N
    N -->|écrit le résultat| S
    N -->|oui humain si besoin| H[Humain]
    S -->|vues de résultat| F[Front et CEO]
```

| Agent ([fiches](../agents/README.md)) | Lit | Écrit |
|---|---|---|
| Flow de scoring (n8n) | `lead`, `utilisateur`, comptes connectés et activité | `score_lead` (score, détail, palier, offre, raison ; table de la base de l'équipe, pas encore dans `schema.sql`) |
| **1 · Acquisition (Dust + n8n), celui d'hector** | `agent3_a_traiter` (seule vue lue par Dust), `leads_acquisition_contactables`, `commentaire_social`, `entreprise_cible` | `lead`, `lead_acquisition`, `commentaire_social`, `action_acquisition` |
| 2 · Adhésion (Dust) | les leads sans compte (`lead`) et leurs derniers messages | le message envoyé (à adapter : dans `schema.sql`, la table `message` exige un utilisateur inscrit) |
| 3 · Conversion (Dust) | le top 10 de `score_lead` (ou `gratuits_a_payer`) | `message`, puis `abonnement` à la conversion |
| 4 · Rétention (Dust) | `abonnement`, dernière visite de l'utilisateur | `message` (brouillon en attente du oui humain) |

Le CEO suit `taux_payants` et `agent3_resultat`. Les agents 2, 3 et 4 sont construits par les autres membres de l'équipe ; leurs règles viennent de la démo de l'équipe.

### Exemple : le parcours d'un lead LinkedIn (agent 3)

1. Une dirigeante de PME voit la publicité « Bilan patrimonial du dirigeant », remplit le formulaire et coche la case d'accord.
2. n8n récupère le lead : il écrit une ligne dans `lead`, et une dans `lead_acquisition` avec la phrase d'accord, la date, le pays et le score (fonction `calcul_score_acquisition`).
3. n8n lit `leads_acquisition_contactables`. Le lead y est (accord donné, pas d'opposition).
4. n8n envoie à Dust seulement `id_lead`, le pays, la séniorité, la tranche de patrimoine et le score.
5. Dust répond par exemple `A1_bienvenue_essai` avec sa raison. n8n l'écrit dans `action_acquisition` et envoie l'e-mail. Pour un rendez-vous conseiller, `oui_humain_requis` est vrai et rien ne part avant qu'un humain valide.
6. Elle s'inscrit : `lead.id_utilisateur` est rempli. Si elle passe sur Plus, `agent3_resultat` la compte comme nouvelle payante de l'agent.

## 7. Essayer la base

1. Dans Supabase, ouvre l'éditeur SQL.
2. Colle et lance `schema.sql`, puis `acquisition.sql`.
3. Essaie :

```sql
select * from taux_payants;          -- 40 % sur les 5 utilisateurs d'exemple
select * from gratuits_a_payer;      -- Camille en tête : « maintenant (signal < 48 h) »
select * from agent3_resultat;       -- « Trop tôt » : il faut au moins 30 nouveaux venus de l'agent
```

Toutes les données d'exemple sont fictives (adresses `example.com`).
