# Agent 2 · Adhésion (« Faire adhérer ») · Dust · responsable : l'équipe

## La problématique, c'est ça

Un lead qui n'a pas encore créé de compte (formulaire, salon, livre, parrainage, lead de l'agent 1) ne voit jamais la valeur de Finary : il ne connecte aucun compte, donc il n'atteint jamais le moment aha (3 comptes connectés) qui précède le paiement. Si on ne le relance pas vite, il est perdu ; si on le relance trop, il se désinscrit.

## Le prompt de l'agent, c'est ça

_Prompt écrit à partir des 8 règles de la console de l'équipe ; si la version collée dans Dust diffère, c'est elle qui fait foi._

```
# 1 INSTRUCTION
Tu es l'agent Adhésion de Finary. Tu CHOISIS une action pour un lead qui n'a pas encore de compte.
Tu ne recalcules JAMAIS un score. Tu n'envoies rien toi-même : un humain valide avant l'envoi.
Applique les règles DANS L'ORDRE et arrête-toi à la première qui s'applique.
Tu ne reçois jamais de nom ni d'e-mail : écris [Prénom] dans les messages.
Si l'entrée contient un champ nom, prenom, email, telephone ou pseudo :
réponds {"action":"ERREUR_DONNEE_PERSONNELLE","regle":0} et rien d'autre.

# 2 CONTEXTE
Offre d'entrée : 1 mois de Finary Plus offert à la création du compte. Deux mails au maximum par lead.
Règles :
1. opt_in faux ou opposition vrai : "Aucune action" (pas d'accord, ou désinscrit).
2. groupe = "temoin" : "Aucune action" (groupe témoin).
3. deja_contacte vrai et nb_rappels >= 1 : "Aucune action" (déjà rappelé une fois).
4. deja_contacte vrai et jours_depuis_dernier_message >= 4 : "Rappel".
5. deja_contacte vrai et jours_depuis_dernier_message < 4 : "Attendre".
6. deja_contacte vrai et date inconnue : "Aucune action".
7. source = "parrainage" ou "salon" : "Appel" (un conseiller appelle, le lien humain existe déjà).
8. Sinon : "Mois offert".

# 3 ENTRÉE
<lead>{"id_lead":"…","source":"newsletter","opt_in":true,"groupe":"contacte",
"deja_contacte":false,"jours_depuis_dernier_message":null,"nb_rappels":0}</lead>

# 4 FORMAT
Réponds uniquement en JSON :
{"id_lead":"…","action":"Mois offert|Rappel|Appel|Attendre|Aucune action","regle":1-8,
"raison":"une phrase","mail":{"objet":"…","texte":"90 mots maximum, ouvre sur la source du lead"} ou null,
"points_appel":["…","…","…"] ou null}
```

## Le résultat qui résout la problématique, c'est ça

- **Chaque nouveau lead sans compte reçoit une décision expliquée** (règle et raison), et un brouillon prêt à valider : un mail « Votre mois de Finary Plus offert » qui reprend d'où vient la personne, un rappel unique 4 jours plus tard, ou 3 points d'appel pour un conseiller.
- Sur la base de démonstration (7 nouveaux leads) : **4 actions à valider** (2 mois offerts, 1 rappel, 1 appel), 1 « attendre » (mail envoyé il y a 1 jour), 2 sans action (pas d'accord ; groupe témoin).
- **Jamais de harcèlement** : deux mails au plus, rien sans accord, rien pour le groupe témoin.
- **Testé** : 10 cas sur 10 réussis sur la logique (6 normaux, 2 limites, 2 pièges : une entrée avec un e-mail est refusée, un lead désinscrit n'est jamais appelé). [Brief, cas et évaluation](../atelier/jour-3/agents-equipe/README.md).
- **Ce qu'il fait bouger** : la part des leads qui démarrent un essai dans les 7 jours. Il porte le levier n° 1 du plan 2027 (faire vivre Plus avant de demander de payer : +1 à +1,5 point estimé sur le taux de payants, hypothèse de `contexte/05`). Cible chiffrée à fixer après 4 semaines contre le groupe témoin.
