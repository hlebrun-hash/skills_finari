# Notre démarche, module par module

Ce document raconte **pourquoi** on a construit chaque morceau du dépôt, dans l'ordre où on l'a fait. Chaque module répond à une question laissée ouverte par le précédent.

```mermaid
flowchart TD
    A["Comprendre Finary<br/>AARRR, aha, queen metric, 3 fuites"] --> B["Fixer le pari<br/>8 % → 12 % de payants en 2027"]
    B --> C["Dessiner le modèle de données<br/>une page, ≤ 10 champs, une question du CEO par champ"]
    C --> D["Construire la base Supabase<br/>tables, liens, vues qui répondent au pari"]
    D --> E["Brancher des agents<br/>n8n calcule, Dust agit, Supabase garde la trace"]
    E --> F["Mesurer<br/>une vue dit si l'agent marche"]
    F -.->|les résultats recalent les hypothèses| B
```

## Module 1 · Comprendre le client (avant l'atelier et jour 1)

**La question :** qui est le client de Finary, et où perd-on de l'argent ?

**Ce qu'on a fait :** une analyse client D2C complète, résumée sur une page.

- **Moment aha** : l'utilisateur a **au moins 3 comptes connectés**. Son patrimoine complet apparaît sur un écran. C'est aussi le moment où il bute sur la limite gratuite (2 synchros) : l'aha et le passage au payant tombent au même endroit.
- **Queen metric** : les **utilisateurs actifs hebdo avec un portefeuille sain** (3 comptes et aucune synchro cassée). L'équipe peut la faire bouger chaque semaine, contrairement à l'ARR qui arrive trop tard.
- **Les 3 fuites de revenu** : synchros cassées chez les payants, le mur essai → payant, l'argent suivi mais pas investi chez Finary.

**Pourquoi :** sans ça, on aurait construit des outils au hasard. Tout le reste (champs du CRM, score, agents) vient de ces trois idées.

Fichiers : [`contexte/04-analyse-client-d2c-complete.md`](../contexte/04-analyse-client-d2c-complete.md), résumé dans [`contexte/01-fiche-aarrr.md`](../contexte/01-fiche-aarrr.md) ; guide d'entretien dans [`contexte/02-questions-entretien.md`](../contexte/02-questions-entretien.md).

## Module 2 · Fixer le pari (jour 1)

**La question :** quel chiffre l'équipe doit-elle faire bouger cette année ?

**Ce qu'on a fait :** à partir du récap du jour 1, on a pris le pari **8 % → 12 % d'utilisateurs payants en 2027**, et on a vérifié s'il était tenable (benchmarks, concurrents).

- Conclusion : faisable (11 à 12 %) **seulement** si on change la façon dont l'utilisateur rencontre l'offre payante : essai Plus offert au moment de l'aha (reverse trial), paywall au moment où l'envie est forte, synchros fiables.
- Ce module nous donne **la question du CRM** : « Quels utilisateurs gratuits vont payer, et quand les atteint-on ? »

**Pourquoi :** un CRM sans question devient un tableur de contacts. Une seule question nous a permis de refuser des champs et des tables.

Fichiers : [`contexte/05-objectif-conversion-8-a-12.md`](../contexte/05-objectif-conversion-8-a-12.md), [`atelier/jour-1/`](../atelier/jour-1/).

## Module 3 · Dessiner le modèle de données (jour 2, matin)

**La question :** quelles données faut-il pour répondre au pari ?

**Ce qu'on a fait :** le modèle sur une page, avant d'ouvrir un outil. Cinq objets : **Utilisateur** au centre, **Compte connecté** (porte l'aha et la fuite synchro), **Signal d'intention** (porte le « quand »), **Abonnement** (le « deal » du D2C), **Point de contact** (chaque message). Dix champs au plus par objet, et pour chaque champ la question du CEO à laquelle il répond.

**Les choix forts :**
- Pas d'objet « Entreprise » ni « Deal » classique : Finary vend à des particuliers, donc l'utilisateur remplace le contact et l'entreprise, et l'abonnement remplace le deal.
- Un champ qui ne répond à aucune question du CEO est supprimé.
- Le patrimoine en tranches, pas en montant exact (RGPD).

Fichiers : [`contexte/06-modele-donnees-crm.md`](../contexte/06-modele-donnees-crm.md), version visuelle [`atelier/jour-2/modele-donnees-crm-finary.html`](../atelier/jour-2/modele-donnees-crm-finary.html).

## Module 4 · Construire la base Supabase (jour 2, après-midi)

**La question :** comment passer du papier à une base qui répond toute seule ?

**Ce qu'on a fait :** un fichier `schema.sql` rejouable. Par rapport au papier :
- le **plan** (gratuit, Lite, Plus, Pro, One) devient une table : c'est l'objet du pari, la colonne `payant` dit qui compte dans les 8 % ;
- on ajoute **lead** (les 100 leads importés, pas encore inscrits) et **changement_plan** (l'historique des passages d'une offre à l'autre) ;
- deux vues donnent les réponses toutes prêtes : `taux_payants` (où en est-on du 8 % → 12 % ?) et `gratuits_a_payer` (qui contacter, et quand ?).

**Pourquoi des vues :** le calcul est écrit une fois, dans la base. Le CEO, le front et les agents lisent le même chiffre.

Le détail complet, avec le diagramme : **[02-supabase.md](02-supabase.md)**.

## Module 5 · Les agents (jour 3)

**La question :** qui fait le travail chaque semaine, sans qu'un humain trie à la main ?

**Ce qu'on a fait en équipe :** cinq agents, un par étape du parcours client (récap d'équipe du 9 décembre) :

| Étape | Agent | Outil | Responsable |
|---|---|---|---|
| 1. Trouver | **3. Acquisition** : fait venir de nouveaux inscrits depuis des sources externes | Dust + n8n | **hector** (détaillé dans ce dépôt) |
| 2. Classer | 1. Scoring : note chaque gratuit sur 100 | n8n + Gemini | équipe |
| 3. Faire payer | 2. Conversion : propose la bonne offre aux mieux notés | Dust | équipe |
| 4. Garder | 4. Anti-désabonnement : retient les payants sur le point de partir | Dust + n8n | équipe |
| 5. Piloter | 5. Pilote hebdo : compare le taux de payants à 12 % chaque lundi et lance les autres | Dust | équipe |

Ce dépôt contient l'agent 3 en entier. Les autres agents sont cités pour leur rôle ; leur construction est faite par les autres membres de l'équipe.

**Les règles communes, et pourquoi :**

| Règle | Pourquoi |
|---|---|
| **n8n calcule, Dust agit.** L'IA ne recalcule jamais un score. | Un calcul doit donner le même résultat à chaque fois ; une IA non. |
| **Jamais de nom, prénom ni e-mail envoyés à une IA**, seulement un identifiant et des signaux chiffrés. | RGPD : minimisation des données. |
| **E-mail seulement avec opt-in**, sinon in-app ou push. | Loi française sur la prospection (CNIL). |
| **Aucun particulier contacté sans son accord.** | Idem ; et c'est ce qui a façonné l'agent 3. |
| **Jamais une remise seule** : d'abord régler le problème ou montrer la valeur. | Une remise seule habitue à attendre la remise. |
| **Groupe témoin** : chaque agent est comparé à des cas qu'il ne touche pas. | Sinon on ne sait pas si c'est l'agent ou la cible qui fait le résultat. |

**Les règles de l'atelier pour chaque agent :** un brief d'une page signé avant de construire (les [4 questions](../contexte/03-4-questions-avant-de-construire.md)), un responsable, une métrique, et un jeu de cas de test écrit avant le build.

## Module 6 · L'agent 3 d'hector : Acquisition

**L'idée de départ :** aller sur LinkedIn chercher les dirigeants de PME, parce qu'être en haut d'une entreprise va souvent avec un patrimoine important, donc une vraie raison de payer Finary.

**Le problème :** scraper LinkedIn est interdit par ses conditions d'utilisation, et écrire à un particulier sans son accord est interdit en France.

**Comment on l'a rendue possible :** on ne va pas chercher les profils, **on les fait venir**.
- **LinkedIn Ads + formulaire Lead Gen** : une publicité ciblée sur les C-level de PME (11 à 250 salariés) en France et pays voisins (BE, LU, CH, DE, IT, ES, MC). La personne laisse ses coordonnées et coche une case d'accord.
- **Commentaires YouTube, Instagram, TikTok** sous les contenus de Finary, lus par les API officielles. On en tire des signaux (« ma boîte », « holding », « IFI »…), puis on jette le texte et le pseudo. On répond sous le commentaire.
- **Registres publics d'entreprises** : proposer un partenariat à une PME (on contacte une entreprise, pas une personne).
- **Partenaires** : webinars avec experts-comptables, CGP, incubateurs.

**Comment on sait qu'il marche :** la vue Supabase `agent3_resultat` compare le taux de payants des nouveaux inscrits venus de l'agent à celui des autres, et affiche un verdict. Il faut au moins 30 nouveaux venus de l'agent et +5 points d'écart pour dire « l'agent marche » (seuils de départ, à recaler).

**Les tests :** 28 cas écrits avant le build (dont 9 sur les commentaires), 11 exemples de commentaires, des tests SQL. La première version échouait sur 4 cas ; l'échec le plus instructif : un CEO avec plus de 500 k€ ne pouvait jamais obtenir de rendez-vous conseiller, parce que son score plafonne à 75 et que le seuil était à 80. La règle et la grille n'avaient pas été écrites ensemble. Seuil corrigé à 70. Tout passe aujourd'hui sur la logique ; **le vrai modèle d'IA reste à tester** (il faut une clé Mistral ou Gemini).

Fichiers : [`atelier/jour-3/agent-3-acquisition/`](../atelier/jour-3/agent-3-acquisition/) (commence par son README, puis la [fiche résultat](../atelier/jour-3/agent-3-acquisition/fiche-resultat.md)).

## Module 7 · Le skill Claude `finary-tool-builder`

**La question :** comment ne pas réexpliquer Finary à chaque fois qu'on demande un outil à une IA ?

**Ce qu'on a fait :** un skill Claude qui connaît déjà le client, le funnel, l'aha, la queen metric et les fuites, et qui pose les 4 questions avant de construire quoi que ce soit.

Fichiers : [`finary-tool-builder/`](../finary-tool-builder/) (installation dans son [README](../finary-tool-builder/README.md)).

## Ce qui reste ouvert

- La définition exacte du taux de payants : actifs 30 jours (choix actuel de `taux_payants`) ou tous les comptes.
- Le seuil de l'aha (3 comptes) et tous les poids des scores : ce sont des hypothèses à recaler sur les vraies données.
- L'agent 3 : tester le vrai modèle d'IA, chiffrer le coût de LinkedIn Ads dans le business case, vérifier que l'offre Finary est disponible dans chaque pays visé.
