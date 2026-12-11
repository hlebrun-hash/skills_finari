# Jour 2 · mardi 8 décembre 2026 · Construire notre CRM

**La question de notre CRM : « Quels utilisateurs gratuits vont payer, et quand les atteint-on ? »**
**La question du checkpoint 2 : « Qui j'appelle cette semaine, et combien on signe d'ici le 31 décembre ? »**

## La réponse d'abord

On a dessiné le modèle sur une page, puis on l'a construit dans Supabase : **8 tables, toutes reliées à l'utilisateur, et 2 requêtes sauvegardées qui répondent au pari**. `gratuits_a_payer` dit qui contacter et quand ; `taux_payants` suit le 8 % → 12 %. L'après-midi, un flow n8n note chaque lead sur 100 et Gemini explique le top 10.

## Les critères du jour, et où les trouver

Critères repris des slides du jour 2 (« What you hand in », « What done looks like at 12:00 », les missions de l'après-midi et le checkpoint 2).

| Critère des slides | Notre rendu | Où | État |
|---|---|---|---|
| Modèle sur une page : la question en haut, les objets, les liens, 10 champs max, une question du CEO par champ | 5 objets, 38 champs, chacun avec sa question | [06-modele-donnees-crm.md](../contexte/06-modele-donnees-crm.md), [version visuelle](../atelier/jour-2/modele-donnees-crm-finary.html) | ✅ |
| **Tables** : une par objet, 10 champs max | 8 tables, 10 champs au plus (clé primaire non comptée) | [schema.sql](../atelier/jour-2/supabase/schema.sql) | ✅ |
| **Leads** : une table prête pour l'import de 100 leads | `lead`, colonnes d'import en texte, statut, accord, lien vers l'utilisateur à l'inscription | schema.sql | ✅ |
| **Links** : des clés étrangères, pas des noms tapés | `id_utilisateur` partout, `plan` en référentiel | [diagramme](../docs/02-supabase.md#2-le-diagramme) | ✅ |
| **Yours** : l'objet du pari en table | `plan` (gratuit, Lite, Plus, Pro, One), colonne `payant` = qui compte dans les 8 % | schema.sql | ✅ |
| **Query** : au moins une requête sauvegardée qui répond au pari | `gratuits_a_payer`, `taux_payants` | schema.sql | ✅ |
| **Records** : 5 lignes par table | 5 lignes fictives par table (`example.com`) | schema.sql | ✅ |
| **Repo** : schema.sql, le pari, ce qui a cassé dans le Sheet | schema.sql, le pari, et les 6 cassures rejouées | Ci-dessous | ✅ |
| Import des 100 leads et les 6 questions | Les 6 questions, réponses tirées de notre schéma | Ci-dessous | ✅ |
| Scoring n8n : chaque lead a un score, une raison, une requête triée | Flow de scoring, grille en 6 critères, top 10 expliqué | [agents/0-flow-scoring.md](../agents/0-flow-scoring.md) | ✅ |
| Forecast : deux nombres (brut et nettoyé) au 31 décembre, avec ce qu'on a retiré | Brut 1 907,98 €, nettoyé 1 889,48 € ; 5 passages retirés ; une baleine pèse 61 % du pipeline | [forecast/](../atelier/jour-2/forecast/README.md) (30 passages fictifs, SQL testé) | ✅ |
| RGPD : peut-on écrire à ces 100 personnes ? | `opt_in_marketing` sur `lead` et `utilisateur` ; la vue ne garde que les gratuits avec accord | schema.sql | ✅ |

## Le modèle

| Table | Pourquoi elle existe | Question du CEO |
|---|---|---|
| `plan` | L'objet du pari : les offres et leur prix | Combien paient aujourd'hui ? |
| `utilisateur` | La personne qu'on veut faire payer (au centre) | Quels gratuits ont le profil d'un futur payant ? |
| `lead` | Le prospect pas encore inscrit | D'où viennent les futurs inscrits ? |
| `compte_connecte` | Les comptes reliés | Qui a atteint l'aha (3 comptes) ? Qui a une synchro cassée ? |
| `evenement` | Les signaux d'intention (limite des 2 synchros, paywall vu) | **Quand** contacter ? |
| `abonnement` | L'essai ou l'abonnement (le « deal » du D2C) | Où perd-on les essais ? |
| `changement_plan` | L'historique gratuit → Lite → Plus | Combien de temps entre inscription et paiement ? |
| `message` | Chaque contact (e-mail, push, in-app, support) | Quel message a fait payer ? |

**Pourquoi pas les six objets universels tels quels.** Finary vend à des particuliers : pas d'entreprise cliente, pas de commercial. L'utilisateur remplace Contact et Company, l'abonnement remplace le Deal, le message remplace l'Activity. Le lead reste un lead, et il se convertit en utilisateur sans être supprimé (il garde sa source).

Le détail complet, avec le diagramme des relations : [docs/02-supabase.md](../docs/02-supabase.md).

## Ce qui casse dans un Sheet, et comment Supabase le règle

Les 6 tests du cours, rejoués sur notre modèle.

| Test du cours | Ce qui casse dans un Sheet | Dans notre Supabase |
|---|---|---|
| Renommer une entreprise (chez nous : une offre) | Il faut corriger le nom tapé à la main sur chaque ligne | `plan_actuel` pointe vers `plan.code` : on change le nom une fois |
| Donner un 2e deal à un contact (chez nous : un 2e abonnement) | Nouvelle colonne ou ligne en double | Une ligne de plus dans `abonnement`, liée par `id_utilisateur` |
| La même personne deux fois, avec deux e-mails | Rien ne l'empêche | `utilisateur.email` est unique ; pour les leads importés, une requête repère les doublons |
| Deux personnes modifient la même ligne | Le dernier écrase l'autre, sans trace | Chaque ligne est enregistrée à part ; `changement_plan` garde l'historique |
| La formule « revenu du trimestre » | Formule fragile, casse quand on déplace une ligne | Une requête sauvegardée (`taux_payants`) |
| Pas d'historique des interactions | On ne sait pas qui a été relancé | Table `message`, avec la date et le résultat |

## Les 100 leads : les 6 questions du cours

| Question | Notre réponse |
|---|---|
| **Cycle de vie** : à quelle étape sont les 100 nouveaux ? | `statut = 'nouveau'` par défaut ; ils passent à `contacte`, `qualifie`, `converti` ou `perdu` |
| **Deals** : 0 ou 100 créés ? | 0 : un lead n'est pas une vente. Un abonnement n'existe qu'à l'essai ou au paiement |
| **Tri** : les leads à appeler cette semaine en 3 clics | `gratuits_a_payer`, classée par score, avec la colonne « quand » |
| **Données perdues** : où vont les colonnes non prévues ? | Colonnes d'import en texte (`source`, `interet`) pour que le CSV passe ; le reste est à mapper avant l'import |
| **Source** : d'où vient chaque lead ? | `lead.source` (YouTube, salon, livre, newsletter, LinkedIn…) |
| **Base légale** : à qui a-t-on le droit d'écrire ? | `opt_in_marketing` : e-mail seulement s'il est vrai, sinon message dans l'app |

## L'après-midi : le scoring

Le flow n8n note chaque lead sur 100 (besoin, engagement, capacité, timing, canal, bonus), chaque lundi. Le score est calculé en code ; Gemini écrit seulement la raison du top 10, sans nom ni e-mail. Un lead sur cinq est mis en groupe témoin. Sur la base de démonstration : 91 leads notés, 14 chauds, 26 tièdes, 51 froids.

La fiche complète (problématique, prompt, résultat) : [agents/0-flow-scoring.md](../agents/0-flow-scoring.md).

**Réponse à « qui j'appelle cette semaine ? »** : le top 10 de `score_lead` hors groupe témoin, de 72 à 89 sur 100 sur la démo.
**Réponse à « combien on signe d'ici le 31 décembre ? »** : 1 889,48 € de forecast nettoyé (1 907,98 € brut). On a retiré 5 passages : 2 dates de signature passées, 2 sans activité depuis plus de 45 jours, 1 sans montant. Attention : un seul passage Finary One (2 500 €) fait 1 500 € du forecast ; sans lui, on signe environ 389 €. Détail : [atelier/jour-2/forecast/](../atelier/jour-2/forecast/README.md).

Fichiers du jour : [exercice](../atelier/jour-2/CRM-for-Revenue-Jour2-Build-your-own-CRM.pdf), [supabase/](../atelier/jour-2/supabase/).
