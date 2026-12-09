# Fiche résultat · Agent externe (dirigeants de PME)

9 déc. 2026 · hector · Atelier Speak & Launch, pari Finary 8 % → 12 % de payants
Version en ligne : https://claude.ai/artifact/Y1UgERHJ21QuXmXxg2YSGW

**En une phrase :** l'agent fait venir sur Finary des dirigeants de PME repérés grâce à LinkedIn et aux commentaires laissés sous les contenus Finary (YouTube, Instagram, TikTok), sans scraping et seulement avec leur accord, et une seule ligne dans Supabase dit s'il marche.

## Le problème
Finary n'a pas assez d'utilisateurs dirigeants de PME. Ce sont pourtant eux qui ont le plus de patrimoine à suivre et le plus de raisons de payer. Nos canaux actuels (YouTube, livre, SEO) ne vont pas les chercher là où ils sont : sur LinkedIn.

## La cible
- **Qui :** les C-level de PME de 10 à 249 salariés (CEO, fondateurs, DAF, directeurs généraux, associés).
- **Où :** France et pays voisins : Belgique, Luxembourg, Suisse, Allemagne, Italie, Espagne, Monaco.
- **Pourquoi :** quand on dirige une entreprise, on a souvent un patrimoine important (hypothèse à vérifier avec les premiers résultats).

## Comment l'agent fonctionne
On ne va pas chercher les profils : **on les fait venir.**
1. Une publicité LinkedIn Ads est montrée aux C-level de PME dans les 8 pays, avec un formulaire LinkedIn qui demande leur accord (ex. « Bilan patrimonial du dirigeant en 5 minutes »).
2. n8n récupère les réponses par l'API officielle de LinkedIn, refuse tout lead sans accord, enlève les doublons et calcule un score sur 100 (règles fixes, pas d'IA).
3. L'agent (Dust, ou Mistral dans n8n) reçoit seulement un identifiant et des chiffres, jamais un nom ni un e-mail. Il choisit une action dans une liste fermée : essai Plus, invitation à un webinar, rendez-vous conseiller, ou rien.
4. Il lit aussi, par les API officielles, les commentaires laissés sous les vidéos et posts de Finary sur YouTube, Instagram et TikTok. n8n y repère des signaux (« ma boîte », « holding », « IFI », « combien coûte Plus ? »), puis jette le texte et le pseudo. Un commentateur qualifié reçoit une réponse sous son commentaire avec le lien du bilan dirigeant (sur Instagram, une réponse privée est possible avec un oui humain). Les mineurs, le spam, les demandes de support et les « ne me répondez plus » sont écartés.
5. En parallèle, il prépare des propositions de partenariat pour des PME trouvées dans les registres publics (France, Belgique, Suisse). Un humain les envoie.
6. Rendez-vous conseiller, partenariat et suppression de données demandent toujours un oui humain.

## La métrique
**Nombre de nouveaux payants directs venus de l'agent, par mois.**

| | Valeur |
|---|---|
| Départ | 0 (canal nouveau) |
| Cible fin T2 2027 | 40 nouveaux inscrits et 10 nouveaux payants par mois (notre estimation) |
| Lien avec le pari | chaque payant fait monter le taux de 8 % vers 12 % |

## Comment on sait si l'agent marche
On compare le **taux de payants** de deux groupes de nouveaux utilisateurs inscrits depuis le lancement : ceux venus de l'agent, et tous les autres. Un groupe témoin (même cible, e-mail standard seulement) vérifie que la différence vient bien de l'agent.

| Verdict affiché | Quand |
|---|---|
| Trop tôt | moins de 30 nouveaux utilisateurs venus de l'agent |
| L'agent marche | taux de l'agent au moins 5 points au-dessus des autres |
| Pas de différence | écart entre 0 et 5 points |
| L'agent ne marche pas | taux de l'agent égal ou inférieur aux autres |

Pour le front : `select * from agent3_resultat;` (une ligne : les deux taux, l'écart, le nombre de nouveaux payants, le verdict). `agent3_resultat_mensuel` donne les mêmes chiffres mois par mois, et `agent3_resultat_par_canal` les donne par canal (LinkedIn, commentaires YouTube, Instagram, TikTok) pour savoir lequel rapporte vraiment.

## Résultats des tests (9 déc.)

| Test | Résultat |
|---|---|
| Comportement de l'agent : 28 cas (10 prévus, 9 cas limites, 9 commentaires) | 28/28 |
| Dont conformité (accord, nom ou pseudo envoyé à l'IA, pays hors zone, effacement, mineur) | 13/13 |
| Mots-clés des commentaires : 11 exemples | 11/11 (2 bugs trouvés puis corrigés) |
| Verdict « l'agent marche-t-il ? » : 4 scénarios, plus le verdict par canal | tous bons |
| Score et filtre des leads contactables dans Supabase (Postgres 16) | tous corrects |

La première version était **bloquée** (4 échecs). Le plus instructif : un CEO avec 1 M€ ne pouvait jamais obtenir de rendez-vous conseiller (score plafonné à 75, seuil à 80) ; seuil passé à 70. Autres corrections : les entreprises ne sont plus bloquées par la règle d'accord des particuliers, une demande d'effacement efface enfin, un score manquant n'envoie plus rien.

## Risques et garde-fous

| Risque | Garde-fou |
|---|---|
| Scraper LinkedIn (interdit par ses conditions d'utilisation) | Aucun scraping : publicité et API officielle seulement |
| Écrire à des particuliers sans accord (CNIL, RGPD) | Case d'accord obligatoire, sinon aucune action |
| Données envoyées à l'IA | Seulement un identifiant et des chiffres |
| 8 pays aux règles différentes | Accord dans la langue du pays, pays hors liste bloqués |
| Données gardées trop longtemps | Plus de contact après 3 ans sans échange |
| Commentaires : donnée personnelle (RGPD) et règles des plateformes | API officielles, seulement sous les contenus Finary ; ni pseudo ni texte gardés ; pas de visite de profils ; intérêt légitime annoncé dans la politique de confidentialité |
| Répondre à un mineur (TikTok surtout) | Signal « mineur probable » = aucune réponse commerciale |
| Réponses perçues comme du spam | Textes fixes, une réponse par personne, plafond par jour |

## Limites et hypothèses
- Les tests vérifient les règles et la base. **Le vrai modèle n'a pas encore tourné** : `MISTRAL_API_KEY=ta_clé python3 tests/lancer_tests.py --mistral` avec la clé de l'atelier.
- Chiffres cibles, seuils du verdict (30 utilisateurs, +5 points) et poids du score : hypothèses à recaler après 4 semaines.
- Coût de LinkedIn Ads sur cette cible : à chiffrer dans le business case de jeudi.
- À confirmer : l'offre Finary est-elle disponible dans chacun des 8 pays ?
- Commentaires : l'accès à l'API TikTok (compte Business) reste à demander, et les mots-clés sont à recaler sur les vrais commentaires des chaînes Finary.
