# Jour 2 · Le modèle de données du CRM Finary sur une page

8 décembre 2026 · hector · version visuelle : https://claude.ai/artifact/PzUCdz4hrxZxAoEb4FMJWj

Exercice du Jour 2 « Build your own CRM » (slides dans `atelier/jour-2/`) : dessiner son modèle de données avant d'ouvrir un écran. Une page, la question du pari en haut, les objets universels plus ceux du pari, les liens, dix champs maximum par objet, et pour chaque champ la question du CEO à laquelle il répond.

**(hyp.)** = hypothèse à valider avec les données produit et HubSpot.

## La question du pari

> **8 % des utilisateurs paient. Objectif 12 % en 2027.**
> **Quels utilisateurs gratuits vont payer, et quand les atteint-on ?**

Chaque table et chaque champ servent cette question, et rien d'autre.

## Les objets et leurs liens

```
Compte connecté ◀── connecte (1:N) ── Utilisateur ── déclenche (1:N) ──▶ Signal d'intention
                                          │
                                          ├── souscrit (1:N) ──▶ Abonnement
                                          │
                                          └── reçoit (1:N) ──▶ Point de contact
                                                                   ├ ─ ─ répond à (N:1, optionnel) ─ ─▶ Signal d'intention
                                                                   └ ─ ─ relance (N:1, optionnel) ─ ─▶ Abonnement
```

- **Utilisateur** au centre (HubSpot Contact). Il remplace Lead et Company du modèle type.
- **Compte connecté** et **Signal d'intention** sont les objets propres au pari : l'un porte l'aha (3 comptes) et la fuite n° 1 (synchro cassée), l'autre porte le « quand ».
- **Abonnement** est le « deal » du D2C (HubSpot Deal, pipeline « Conversion »).
- **Point de contact** est l'activité : e-mail, push, in-app, support. Il peut pointer vers le signal auquel il répond et l'abonnement qu'il relance (liens optionnels).

## Les champs, et la question du CEO de chacun

### Utilisateur · 10 champs

| Champ | Valeurs | Question du CEO |
|---|---|---|
| email | texte | À qui envoie-t-on la relance ? |
| opt_in_marketing | oui / non | Combien de gratuits a-t-on le droit de contacter ? |
| date_inscription | date | Quelle cohorte convertit le mieux à J35 et J90 ? |
| canal_acquisition | YouTube, SEO, parrainage, affilié… | Quel canal amène des futurs payants, pas juste des inscrits ? |
| plan_actuel | gratuit, Lite, Plus, Pro | Combien paient aujourd'hui ? (numérateur des 8 %) |
| date_derniere_visite | date | Qui compte dans le dénominateur (actif 30 j) ? |
| nb_comptes_connectes | calculé | Combien sont au moment aha ? |
| date_aha | date du 3e compte | Combien de jours entre inscription et aha ? |
| tranche_patrimoine | < 50 k€, 50–500 k€, > 500 k€ | Qui a assez de patrimoine pour que Plus vaille son prix ? |
| score_propension | 0–100, calculé | Quels gratuits vont payer ? (la question) |

### Compte connecté · 6 champs (objet du pari)

| Champ | Valeurs | Question du CEO |
|---|---|---|
| utilisateur | lien | À qui appartient ce compte ? |
| type_compte | banque, courtier, crypto, immo, assurance-vie | Les investisseurs actifs paient-ils plus ? (hyp. : oui) |
| etablissement | liste | Quelles connexions cassent le plus ? Chez qui dort l'argent à capter ? |
| date_connexion | date | Quand arrive le 3e compte, avant ou après la fin d'essai ? |
| statut_synchro | OK, erreur, déconnecté | Combien voient un patrimoine faux ? |
| date_derniere_synchro_ok | date | Depuis quand c'est cassé ? (alerte au-delà de 7 j) |

### Signal d'intention · 5 champs (objet du pari)

| Champ | Valeurs | Question du CEO |
|---|---|---|
| utilisateur | lien | Qui vient de montrer de l'intérêt ? |
| type_signal | limite 2 synchros, paywall vu, simulateur, retour hebdo… | Quel moment précède le plus souvent l'achat ? |
| fonction_visee | historique, TRI, frais, projection… | Quelle fonction payante fait le plus envie ? |
| date | date et heure | Le signal est-il encore chaud ? (< 48 h) |
| plateforme | iOS, Android, web | Où placer le paywall et le message ? |

### Abonnement · 10 champs (HubSpot Deal)

| Champ | Valeurs | Question du CEO |
|---|---|---|
| utilisateur | lien | Qui paie ? |
| plan | Lite, Plus, Pro | Quelle offre se vend le mieux ? |
| etape | essai, payant, perdu en essai, résilié, déclassé | Où perd-on les essais ? |
| origine | reverse trial, essai manuel, paywall, achat direct | Quel levier crée les payants ? |
| date_fin_essai | date | Qui relancer cette semaine ? |
| date_conversion | date | Combien de jours entre inscription et paiement ? |
| periodicite | mensuel, annuel | Quelle part d'annuels, qui churnent moins ? |
| montant_annuel | € | Combien rapporte un payant, remises comprises ? |
| date_renouvellement | date | Qui risque de partir ce mois-ci ? |
| motif_perte | prix, synchro, pas assez de valeur, autre | Pourquoi ceux qui ne paient pas disent-ils non ? |

### Point de contact · 7 champs (activité)

| Champ | Valeurs | Question du CEO |
|---|---|---|
| utilisateur | lien | Qui a-t-on atteint ? |
| canal | e-mail, push, in-app, support | Quel canal fait convertir ? |
| sequence | J1, J7, J12 essai, fin d'essai, win-back J30… | Quelle séquence rapporte des payants ? |
| date_envoi | date et heure | Quand l'a-t-on atteint ? |
| resultat | envoyé, ouvert, cliqué, converti | Le message a-t-il marché ? |
| signal_lie | lien (optionnel) | En combien de temps répond-on à un signal ? |
| abonnement_lie | lien (optionnel) | Quel contact a fait basculer l'essai ? |

Total : 5 objets, 38 champs. Montants en tranches pour limiter les données personnelles (RGPD).

## Comment le modèle répond, chaque lundi

**Qui va payer ?** Un score de propension simple, à recaler sur la cohorte 2026 (gratuits devenus payants contre restés gratuits). Poids de départ, tous **(hyp.)** :

| Critère | Points |
|---|---|
| Aha atteint en 7 jours | +30 |
| Limite des 2 synchros atteinte | +20 |
| Paywall vu ces 7 derniers jours | +15 |
| Patrimoine 50 à 500 k€ | +15 |
| Actif 3 semaines sur 4 | +10 |
| Venu par YouTube ou parrainage | +10 |
| Synchro cassée depuis plus de 7 j | −30 |
| Seuil de contact | ≥ 60 |

**Quand les atteindre ?**
- Dans les 48 h après un signal fort (limite des 2 synchros, paywall vu).
- Avant J12 de l'essai (`date_fin_essai`).
- Jamais avec une synchro cassée : on répare d'abord (fuite n° 1), on vend ensuite.
- On mesure le délai signal → contact grâce au lien Point de contact → Signal. Cible < 48 h **(hyp.)**.

**La vue du lundi**
- Gratuits avec score ≥ 60 et opt-in, sans contact depuis 7 jours.
- Essais qui finissent cette semaine, par origine (reverse trial ou non).
- Conversion à J35 par canal et par tranche de patrimoine.
- Taux de payants = plan payant ÷ actifs 30 jours (dénominateur à figer en janvier).

## Ce qu'on a retiré du modèle type

- **Leads** fusionné dans Utilisateur : la question porte sur des gratuits déjà inscrits.
- **Companies** supprimé : pas d'entreprise en D2C. Le mode holding reste un plan (Pro).
- **DealContacts** supprimé : une personne, un abonnement.
- Pas de nom, de téléphone ni de montant exact : inutiles pour la question.

## Dans HubSpot

- Utilisateur = Contact ; Abonnement = Deal dans un pipeline « Conversion » ; Point de contact = activités et e-mails marketing natifs.
- Compte connecté et Signal = objets personnalisés, réservés à l'offre Enterprise (à vérifier sur le contrat).
- Sans Enterprise : on les agrège en propriétés du contact (nombre de comptes, dernier signal et sa date).

## Hypothèses à valider

- Le seuil de l'aha à 3 comptes et les poids du score.
- Les données de synchro et de paywall remontent-elles déjà du produit vers HubSpot ? Probablement non.
- La définition du dénominateur (actifs 30 jours ou tous les comptes), déjà ouverte dans `05-objectif-conversion-8-a-12.md`.
