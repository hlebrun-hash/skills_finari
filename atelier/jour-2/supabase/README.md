# Jour 2 · Le CRM Finary dans Supabase

## Le pari

8 % des utilisateurs de Finary paient. Objectif : 12 % en 2027.

**La question que le CRM doit trancher : quels utilisateurs gratuits vont payer, et quand les atteint-on ?**

Le modèle papier est dans [`contexte/06-modele-donnees-crm.md`](../../../contexte/06-modele-donnees-crm.md).

**Pour comprendre toute la base (diagramme, pourquoi chaque table et chaque vue, tables de l'agent 3, lecture et écriture des agents), lis [`docs/02-supabase.md`](../../../docs/02-supabase.md).**

## Le schéma : `schema.sql`

Colle le fichier dans l'éditeur SQL de Supabase et lance-le. Il est rejouable : il efface puis recrée tout (attention aux données saisies à la main).

| Table | Rôle | Clé primaire | Clés étrangères |
|---|---|---|---|
| `plan` | **Objet du pari** : les offres gratuit, lite, plus, pro, one | `code` | — |
| `utilisateur` | Le gratuit qu'on veut faire payer | `id_utilisateur` | `plan_actuel` → plan |
| `lead` | Prospect pas encore inscrit (import de 100 leads) | `id_lead` | `id_utilisateur` → utilisateur (à l'inscription) |
| `compte_connecte` | L'aha (3 comptes) et la fuite synchro | `id_compte` | `id_utilisateur` |
| `evenement` | Le signal d'intention : le « quand » | `id_evenement` | `id_utilisateur` |
| `abonnement` | Le « deal » : essai → payant ou perdu | `id_abonnement` | `id_utilisateur`, `plan` → plan |
| `changement_plan` | L'historique des passages d'une offre à l'autre | `id_changement` | `id_utilisateur`, `id_abonnement`, `ancien_plan` / `nouveau_plan` → plan |
| `message` | Chaque fois qu'on atteint l'utilisateur | `id_message` | `id_utilisateur`, `id_evenement`, `id_abonnement` |

Dix champs au plus par table. Cinq lignes d'exemple par table, fictives (emails `example.com`).

## Les requêtes sauvegardées

- `select * from gratuits_a_payer;` répond au pari : les gratuits avec opt-in, classés par score de propension, avec **quand** les contacter (maintenant si signal < 48 h, cette semaine, attendre un signal, ou réparer la synchro d'abord). Les poids du score sont des hypothèses à recaler sur la cohorte 2026.
- `select * from taux_payants;` suit le 8 % → 12 % : payants ÷ actifs 30 jours.

## Ce qui a cassé dans le Sheet

À compléter par hector.

## Import des leads

Table `lead`, colonnes attendues dans le CSV : `email`, `prenom`, `source`, `opt_in_marketing` (true/false), `interet`. `id_lead`, `statut` et `date_creation` se remplissent seuls. Pas de contrainte d'unicité sur l'email pour que l'import passe ; pour repérer les doublons ensuite :

```sql
select email, count(*) from lead group by email having count(*) > 1;
```
