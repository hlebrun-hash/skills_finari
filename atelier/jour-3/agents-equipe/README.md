# Agents 2, 3 et 4 · briefs, cas de test, évaluation

Fichiers de construction des agents Adhésion, Conversion et Rétention. Leur présentation finale (problématique, prompt, résultat) est dans [`agents/`](../../../agents/README.md).

Les règles viennent de la [démo de l'équipe](https://claude.ai/artifact/QBhGEvYwi7WbsLZnoMxCHK). Les chiffres marqués « hypothèse » sont nos estimations, à recaler après 4 semaines contre le groupe témoin.

## Brief · Agent 2 · Adhésion

Responsable : ______ (le prénom de la personne qui l'a construit et reçoit les alertes)

1. **Le problème business, en une phrase que le CEO validerait.** Les leads qui n'ont pas encore de compte (salon, livre, newsletter, LinkedIn) ne voient jamais la valeur de Finary : sans compte connecté, pas de moment aha, donc pas de paiement.
2. **La métrique qui bouge.** Part des nouveaux leads avec accord qui démarrent leur mois de Plus offert dans les 7 jours. Départ : à mesurer (aucune relance structurée aujourd'hui). Cible : 25 % à fin T1 2027 (hypothèse), contre le groupe témoin.
3. **Les données.** Table `lead` (source, accord, statut, date d'arrivée) et les messages déjà envoyés à ce lead ; remplies par les imports et par n8n. Score du flow de scoring (leads sans compte : 24 sur 100 au plus).
4. **Comment on sait que ça marche.** 10 cas écrits avant le build (6 normaux, 2 limites, 2 pièges), cible 9 sur 10, aucun échec sur les pièges. En production : écart d'essais démarrés entre leads contactés et groupe témoin, relu chaque lundi.

## Brief · Agent 3 · Conversion (agent revenue du cours)

Responsable : ______

1. **Le problème business.** Les gratuits les plus engagés butent sur la limite de 2 synchros sans recevoir d'offre, ou reçoivent la mauvaise : c'est le mur essai → payant, le cœur du pari 8 % → 12 %.
2. **La métrique qui bouge.** Part du top 10 hebdomadaire qui passe payant dans les 30 jours. Départ : à mesurer. Cible : 3 sur 10 (hypothèse ; repère RevenueCat 2026 : 37 à 42 % des essais convertissent), et au moins 10 points de plus que le groupe témoin.
3. **Les données.** Table `score_lead` (score, palier, détail) écrite par le flow de scoring ; `utilisateur` (comptes connectés, jours actifs, tranche de patrimoine, accord) ; date du dernier message.
4. **Comment on sait que ça marche.** 10 cas écrits avant le build, cible 9 sur 10, aucun échec sur les pièges (donnée personnelle, demande de remise). En production : taux de passage payant du top 10 contre le groupe témoin.

## Brief · Agent 4 · Rétention (agent ops du cours)

Responsable : ______

1. **Le problème business.** Les abonnés partent à l'échéance après des semaines sans ouvrir l'app (synchro cassée, valeur oubliée), et la réponse réflexe, la remise, coûte cher et ne se reprend pas.
2. **La métrique qui bouge.** Taux de renouvellement des abonnés repérés « à risque ». Départ : à mesurer. Cible : +5 points contre le groupe témoin à fin T2 2027 (hypothèse).
3. **Les données.** Table `abonnement` (offre, étape, date d'échéance), date de dernière visite de l'utilisateur, demandes de résiliation ou de remboursement venues du support.
4. **Comment on sait que ça marche.** 10 cas écrits avant le build, cible 9 sur 10, aucun échec sur les pièges (donnée personnelle, demande de résiliation). En production : renouvellement des abonnés à risque contre le groupe témoin.

**Les actions qui demandent un oui humain** : tout envoi de message ; toute remise, remboursement, résiliation ou changement de prix. L'agent écrit seulement des brouillons en statut `pending` ; une demande de résiliation part directement à un humain.

## Évaluation

Les 30 cas sont dans [`cas-de-test.md`](cas-de-test.md) et se lancent avec `python3 tests/lancer_tests.py`. Ces tests vérifient **la logique attendue** (les règles écrites en code) ; le prompt dans Dust doit donner la même réponse sur les mêmes cas, ce qui reste à faire avec la clé Gemini ou Mistral.

| Agent | 1re version | Version actuelle | Le pire échec |
|---|---|---|---|
| 2 · Adhésion | 10/10 | 10/10 | Aucun |
| 3 · Conversion | 10/10 | 10/10 | Aucun |
| 4 · Rétention | **7/10** | **10/10** | Voir ci-dessous |

**L'échec le plus instructif (agent 4).** Dans la première version, une échéance proche ne valait qu'1 point, et il en fallait 2 pour agir. Résultat : un abonné qui ouvre encore l'app mais dont l'essai finit dans 4 jours n'était **jamais** contacté, et l'action « rappeler la valeur » ne pouvait jamais se déclencher (elle demandait 2 points sans absence de 7 jours). Trois cas sur dix ratés (R3, R6, R8). Correction : une échéance dans 7 jours ou moins vaut 2 points. C'est le même genre d'erreur que sur l'agent Acquisition : la règle et la grille n'avaient pas été écrites ensemble.

Les garde-fous communs (refus d'une entrée avec un nom ou un e-mail, désinscription respectée, jamais de remise) ont été ajoutés aux trois agents dès la première version.
