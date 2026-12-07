# Les 4 questions avant de construire

Avant de construire un outil pour Finary (avec ou sans Claude), réponds à ces 4 questions en une phrase chacune. Si tu ne sais pas répondre, l'outil n'est pas prêt à être construit : va chercher la réponse d'abord.

Le skill `finary-tool-builder` pose ces questions à l'étape 0.

## Le modèle à copier

```markdown
## Outil : <nom de l'outil>

1. Pour qui, et quelle décision ?
   <qui utilise l'outil> doit <décision ou action> grâce à lui.

2. Quel chiffre doit bouger ?
   Étape AARRR : <Acquisition / Activation / Rétention / Revenu / Recommandation>
   Métrique : <queen metric ou fuite visée> — valeur de départ : <chiffre ou « à mesurer »>

3. Quelles données, et où ?
   - <champ> — source : <HubSpot / produit / support> — existe déjà ? <oui / non>

4. Comment sait-on que ça marche ?
   Test : <ce qu'on fait avant le lancement>
   Réussite si : <seuil chiffré>
```

## Exemple Finary : alerte « synchro cassée » dans HubSpot

**1. Pour qui, et quelle décision ?**
L'équipe support/CRM doit savoir quels abonnés payants contacter en priorité, avant qu'ils ne partent au renouvellement.

**2. Quel chiffre doit bouger ?**
Étape : Rétention (et Revenu au renouvellement).
Métrique : part des abonnés payants avec une synchro cassée depuis plus de 7 jours. C'est la fuite n° 1, et la condition « aucune synchro cassée » de la queen metric (actifs hebdo avec portefeuille sain). Valeur de départ : à mesurer (estimation : 5 à 10 % des connexions en échec chaque semaine, **hypothèse**).

**3. Quelles données, et où ?**

| Champ | Source | Existe déjà ? |
|---|---|---|
| Plan (gratuit, Lite, Plus, Pro) | HubSpot | Probablement oui |
| Date de dernière synchro OK | Produit → HubSpot | Probablement non : à faire remonter |
| Nombre de synchros en erreur | Produit → HubSpot | Probablement non |
| Date de renouvellement | Facturation → HubSpot | À vérifier |
| Propriétaire du contact (support) | HubSpot | Oui |

**4. Comment sait-on que ça marche ?**
Test : casser volontairement **10 connexions de test** (comptes de test, pas de vrais clients).
Réussite si : **au moins 9 alertes arrivent dans HubSpot dans l'heure**, chacune assignée à un membre du support.

Une fois en production, on suit chaque semaine : nombre d'alertes, délai moyen de résolution, et churn au renouvellement des abonnés alertés comparé aux autres.

## D'autres outils à passer au crible

- Tableau de bord du lundi du CEO (queen metric + 3 fuites)
- Séquence e-mail J1-J14 de l'essai pour atteindre 3 comptes connectés (fuite 2)
- Score « suivi → investi » pour cibler Finary Life (fuite 3)
- Calculateur « combien tu paies de frais » pour l'acquisition SEO
