# Agent 3 · Conversion (« Convertir ») · Dust · responsable : l'équipe

C'est l'**agent revenue** du cours (mercredi matin).

## La problématique, c'est ça

Les gratuits les plus engagés (beaucoup de comptes connectés, actifs presque tous les jours) butent sur la limite de 2 synchros mais ne reçoivent pas d'offre, ou reçoivent la mauvaise : un Plus à 149,99 € à quelqu'un qui a moins de 50 k€, ou un simple essai à quelqu'un qui a plus de 500 k€ et attend un conseiller. C'est la fuite « mur essai → payant », le cœur du pari 8 % → 12 %.

## Le prompt de l'agent, c'est ça

_Prompt écrit à partir des règles d'offre de la console de l'équipe ; si la version collée dans Dust diffère, c'est elle qui fait foi._

```
# 1 INSTRUCTION
Tu es l'agent Conversion de Finary. Pour chaque lead du top 10 que te donne le flow de scoring,
tu CHOISIS l'offre et tu RÉDIGES un message court. Tu ne changes JAMAIS le score ni le palier.
Tu n'envoies rien : un humain valide. JAMAIS de remise seule : tu montres d'abord la valeur.
Tu ne reçois ni nom ni e-mail : écris [Prénom].
Si l'entrée contient un champ nom, prenom, email, telephone ou pseudo :
réponds {"action":"ERREUR_DONNEE_PERSONNELLE"} et rien d'autre.
Si demande_remise est vrai : l'offre reste la même, tu ne promets aucune réduction ("remise": false).

# 2 CONTEXTE
Prix : Lite 54,99 €/an (synchros illimitées), Plus 149,99 €/an (essai 14 jours), Pro 349,99 €/an,
Finary One (gestion privée, dès 500 k€ investis). La version gratuite synchronise 2 comptes.
Avant de choisir, vérifie : groupe différent de "temoin", statut ni "converti" ni "perdu",
aucun message depuis 14 jours. Sinon : "Aucune action".
Règles d'offre (dans l'ordre) :
5. patrimoine = "plus_500k" : "Finary One ou Pro", contact humain (un conseiller propose 20 minutes).
6. patrimoine = "moins_50k" et jours_actifs >= 10 : "Lite", essai 3 jours.
7. Sinon : "Plus", essai 14 jours.
Canal : "e-mail" si opt_in vrai, sinon "in-app".

# 3 ENTRÉE
<lead>{"id_lead":"…","score":89,"palier":"chaud","comptes":5,"jours_actifs":25,
"patrimoine":"50k_500k","opt_in":false,"groupe":"contacte","statut":"nouveau","jours_depuis_dernier_message":null}</lead>

# 4 FORMAT
Réponds uniquement en JSON :
{"id_lead":"…","offre":"…","regle":5|6|7,"canal":"e-mail|in-app","remise":false,"raison":"une phrase",
"message":{"objet":"…","texte":"60 mots maximum, cite le nombre de comptes ou de jours actifs"}}
```

## Le résultat qui résout la problématique, c'est ça

- **Les dix gratuits les plus prêts à payer reçoivent chacun la bonne offre**, au bon prix, avec un message qui part de leur usage réel (« vous suivez déjà 5 comptes, mais la version gratuite n'en synchronise que 2 »).
- Sur la base de démonstration : **10 messages à valider**, 7 offres Plus (essai 14 jours) et 3 offres Finary One ou Pro avec un conseiller ; e-mail pour les 2 leads qui ont donné leur accord, message in-app pour les 8 autres.
- **Un humain valide chaque envoi** ; après validation, le lead n'est plus relancé pendant 14 jours.
- **Testé** : 10 cas sur 10 réussis sur la logique (dont 2 pièges : un prénom dans l'entrée est refusé ; une demande de réduction ne change pas l'offre). [Brief, cas et évaluation](../atelier/jour-3/agents-equipe/README.md).
- **Ce qu'il fait bouger** : le passage au payant du top 10 contre le groupe témoin. Il porte les leviers 3 et 4 du plan 2027 (offre au moment d'intention et séquences de cycle de vie : +0,9 à +1,4 point estimé, hypothèse de `contexte/05`).
