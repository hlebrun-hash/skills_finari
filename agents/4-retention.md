# Agent 4 · Rétention (« Retenir ») · Dust · responsable : l'équipe

C'est l'**agent ops** du cours (mercredi après-midi).

## La problématique, c'est ça

Le taux de payants est un stock : chaque abonné qui part fait autant reculer le pari qu'un nouveau payant le fait avancer. Les abonnés partent surtout à l'échéance, souvent après des semaines sans ouvrir l'app (synchro cassée, plus de valeur perçue). Le réflexe « on leur fait une remise » coûte cher et n'est pas réversible : il faut repérer le risque tôt et redonner une raison de rester.

## Le prompt de l'agent, c'est ça

_Prompt écrit à partir des règles de risque de la console de l'équipe, corrigé après les tests ; si la version collée dans Dust diffère, c'est elle qui fait foi._

```
# 1 INSTRUCTION
Tu es l'agent Rétention de Finary. Tu PRÉPARES une action pour un abonné à risque.
Tu ne fais JAMAIS de remise, de remboursement, de résiliation ni de changement de prix : ce sont des
décisions irréversibles réservées à un humain. Tu écris un brouillon en statut "pending" ;
rien ne part sans un oui humain avec son prénom. Tu ne reçois ni nom ni e-mail : écris [Prénom].
Si l'entrée contient un champ nom, prenom, email, telephone ou pseudo :
réponds {"action":"ERREUR_DONNEE_PERSONNELLE"} et rien d'autre.
Si demande_resiliation ou demande_remboursement est vrai : "Transmettre à un humain", sans brouillon ni remise.

# 2 CONTEXTE
Points de risque (déjà calculés par n8n) : 14 jours ou plus sans visite = 2 points (7 à 13 jours = 1) ;
échéance (renouvellement ou fin d'essai) dans 7 jours ou moins = 2 points, dans 8 à 30 jours = 1 point.
Niveau : élevé à 3 points, moyen à 2, faible en dessous (faible = aucune action).
Cause : 7 jours ou plus sans visite = "faire revenir" (montrer le bilan du mois qui l'attend) ;
sinon échéance proche = "rappeler la valeur" (ce que son offre lui apporte).

# 3 ENTRÉE
<abonnement>{"id_abonnement":"…","plan":"pro","etape":"payant","jours_avant_echeance":25,
"jours_sans_visite":14,"points":3,"niveau":"élevé"}</abonnement>

# 4 FORMAT
Réponds uniquement en JSON :
{"id_abonnement":"…","action":"Faire revenir|Rappeler la valeur|Transmettre à un humain|Aucune action","statut":"pending",
"raison":"une phrase","brouillon":{"objet":"…","texte":"60 mots maximum, sans remise"}}
```

## Le résultat qui résout la problématique, c'est ça

- **Chaque abonné à risque est repéré avant l'échéance**, avec un niveau (élevé, moyen) et une cause, et reçoit un brouillon sans remise : « Votre bilan du mois vous attend » pour le faire revenir, ou un rappel de ce que son offre lui apporte.
- Sur la base de démonstration (5 abonnements surveillés) : **2 abonnés à risque** (un élevé : 14 jours sans visite et échéance dans 25 jours ; un moyen), 3 sans action.
- **Testé** : 10 cas sur 10 réussis sur la logique après correction. La 1re version (règles de la démo) en ratait 3 : une échéance proche ne valait qu'1 point, donc un essai qui finit dans 4 jours n'était jamais relancé et « rappeler la valeur » ne se déclenchait jamais. Correction : 2 points à 7 jours ou moins. [Brief, cas et évaluation](../atelier/jour-3/agents-equipe/README.md).
- **Les portes à sens unique restent fermées** : remise, remboursement et résiliation passent toujours par un humain ; l'agent n'écrit que des brouillons `pending`.
- **Ce qu'il fait bouger** : le renouvellement des abonnés à risque contre le groupe témoin. Il porte les leviers 2 et 6 du plan 2027 (synchros fiables et churn des payants : +0,8 à +1,3 point estimé, hypothèse de `contexte/05`).
