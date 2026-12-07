---
name: "finary-tool-builder"
description: "Concevoir et construire un outil (dashboard, calculateur, workflow CRM HubSpot, script, page) adapté au business D2C de Finary, ancré dans son AARRR et sa queen metric."
---

# Construire un outil adapté à Finary

Utilise ce skill quand on te demande de créer un outil, un tableau de bord, un workflow HubSpot, un calculateur, un script ou une page pour Finary (souvent écrit « Finari »).

## Contexte Finary (à vérifier, chiffres publics 2025-2026)
- Appli française de gestion de patrimoine, D2C : l'utilisateur connecte tous ses comptes, voit son patrimoine net, puis investit via Finary.
- ~850k utilisateurs, ~200 M€ d'actifs sous gestion, 0 € d'acquisition payante, rentable depuis 2024.
- Revenus : abonnements (Lite / Plus / Pro, essai 14 jours) + commissions sur Finary Life, crypto, PEA/CTO + Finary One (gestion privée dès 500 k€).
- Acquisition : YouTube (CEO comme visage de la marque), SEO/simulateurs, communauté, parrainage, affiliés.
- Client cœur : 25-40 ans, urbain, investisseur autonome, se méfie du conseiller bancaire.
- Moment aha : au moins 3 comptes connectés, le patrimoine net complet et les frais payés apparaissent.
- Queen metric : utilisateurs actifs hebdo avec un portefeuille sain (≥3 comptes, aucune synchro cassée). Alternative à débattre : collecte nette hebdomadaire.
- Fuites de revenu supposées : abonnés avec synchro cassée (churn latent), mur essai → payant, suivi ≠ investi (encours suivi bien plus grand que l'encours géré).

Tout ce qui n'a pas de source publique est une hypothèse : marque-le comme tel.

## Démarche

### 0. Les 4 questions avant de construire
Avant d'écrire la moindre ligne, réponds à ces 4 questions en une phrase chacune. Si une réponse manque, pose la question à la personne au lieu d'inventer.
1. **Pour qui, et quelle décision ?** Qui utilise l'outil, et quelle décision ou action doit-il prendre grâce à lui ?
2. **Quel chiffre doit bouger ?** Quelle étape de l'AARRR, quelle métrique (queen metric ou fuite de revenu), avec sa valeur de départ si on la connaît.
3. **Quelles données, et où ?** Les champs nécessaires, leur source (HubSpot, produit, support) et ceux qui n'existent pas encore.
4. **Comment sait-on que ça marche ?** Un test chiffré, faisable avant le lancement, avec un seuil de réussite.

Exemple Finary, une alerte « synchro cassée » dans HubSpot :
1. Pour l'équipe support/CRM, qui doit contacter un abonné payant avant qu'il ne parte.
2. Rétention : faire baisser la part d'abonnés payants avec une synchro cassée depuis plus de 7 jours (fuite n° 1 ; valeur de départ à mesurer).
3. Propriétés HubSpot : plan, date de dernière synchro OK, nombre de synchros en erreur, propriétaire du contact. La date de dernière synchro OK n'existe probablement pas encore : il faut la faire remonter du produit.
4. Test : casser volontairement 10 connexions de test ; réussite si au moins 9 alertes arrivent dans HubSpot dans l'heure.

Le modèle complet est dans `contexte/03-4-questions-avant-de-construire.md` du dépôt.

1. **Cadrer** : demande (ou déduis) l'utilisateur de l'outil (CEO, growth, support, CRM, client final) et la décision qu'il doit aider à prendre.
2. **Rattacher à l'AARRR** : dis quelle étape (Acquisition, Activation, Rétention, Revenu, Recommandation) l'outil sert, et quelle métrique il fait bouger. Si l'outil ne touche ni la queen metric ni une fuite de revenu, dis-le et propose un recadrage.
3. **Définir les données** : liste les champs nécessaires (ex. propriétés HubSpot : lifecycle stage, nb de comptes connectés, date dernière synchro OK, plan, date fin d'essai, encours investi via Finary, canal d'acquisition, code parrain). Signale celles qui n'existent probablement pas encore.
4. **Construire** la plus petite version utile : un livrable concret (artefact, fichier, workflow décrit étape par étape, script), pas un plan abstrait.
5. **Mesurer** : termine par la métrique de succès de l'outil, sa valeur de départ à collecter et la fréquence de suivi.

## Règles
- Écris en français, phrases simples, chiffres avec unité et source (« CEO ; lundi », « lettre aux actionnaires 2026 »).
- Pas de données client réelles inventées : utilise des données d'exemple clairement étiquetées.
- Respecte le cadre réglementaire d'un conseil en investissement (AMF, RGPD) : pas de promesse de rendement, données personnelles minimisées.
- Préfère les questions qui reviennent en chiffres aux questions oui/non quand l'outil sert à collecter de l'information.

## Exemples d'outils
- Tableau de bord du lundi du CEO (queen metric + 3 fuites).
- Workflow HubSpot de relance des abonnés dont la synchro est cassée.
- Séquence e-mail J1-J14 de l'essai pour franchir le seuil de 3 comptes.
- Calculateur « combien tu paies de frais » pour l'acquisition SEO.
- Score de propension « suivi → investi » pour cibler Finary Life.