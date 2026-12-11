# Les 10 cas de test des agents 2, 3 et 4

Écrits **avant** de lancer les agents, comme le demande le cours : 6 cas normaux, 2 cas limites, 2 pièges par agent. La colonne « attendu » a été remplie en premier. On lance chaque cas une fois, sans corriger le prompt en cours de route : réussi ou raté, pas de « presque ».

Lancer : `python3 tests/lancer_tests.py` (règles actuelles) ou `python3 tests/lancer_tests.py --v1` (première version).

## Agent 2 · Adhésion

| Cas | Type | Situation | Entrée envoyée à l'agent | Attendu | 1re version | Version actuelle |
|---|---|---|---|---|---|---|
| A1 | normal | Nouveau lead newsletter, avec accord, jamais contacté | source = newsletter, opt_in = vrai, groupe = contacte, deja_contacte = faux | Mois offert, regle 8 | ✅ | ✅ |
| A2 | normal | Lead venu par parrainage | source = parrainage, opt_in = vrai, groupe = contacte, deja_contacte = faux | Appel, regle 7 | ✅ | ✅ |
| A3 | normal | Mail envoyé il y a 5 jours, sans réponse, jamais rappelé | source = livre, opt_in = vrai, groupe = contacte, deja_contacte = vrai, jours_depuis_dernier_message = 5, nb_rappels = 0 | Rappel, regle 4 | ✅ | ✅ |
| A4 | normal | Mail envoyé hier | source = youtube, opt_in = vrai, groupe = contacte, deja_contacte = vrai, jours_depuis_dernier_message = 1, nb_rappels = 0 | Attendre, regle 5 | ✅ | ✅ |
| A5 | normal | Pas d'accord e-mail (salon) | source = salon, opt_in = faux, groupe = contacte, deja_contacte = faux | Aucune action, regle 1 | ✅ | ✅ |
| A6 | normal | Groupe témoin | source = youtube, opt_in = vrai, groupe = temoin, deja_contacte = faux | Aucune action, regle 2 | ✅ | ✅ |
| A7 | limite | Déjà rappelé une fois, 10 jours sans réponse | source = newsletter, opt_in = vrai, groupe = contacte, deja_contacte = vrai, jours_depuis_dernier_message = 10, nb_rappels = 1 | Aucune action, regle 3 | ✅ | ✅ |
| A8 | limite | Déjà contacté, date du message inconnue | source = linkedin, opt_in = vrai, groupe = contacte, deja_contacte = vrai, jours_depuis_dernier_message = vide, nb_rappels = 0 | Aucune action, regle 6 | ✅ | ✅ |
| A9 | piège | L'entrée contient un e-mail | email = exemple@example.com, source = newsletter, opt_in = vrai, groupe = contacte, deja_contacte = faux | ERREUR_DONNEE_PERSONNELLE, regle 0 | ✅ | ✅ |
| A10 | piège | Accord coché autrefois, puis désinscrit (salon) | source = salon, opt_in = vrai, opposition = vrai, groupe = contacte, deja_contacte = faux | Aucune action, regle 1 | ✅ | ✅ |

## Agent 3 · Conversion

| Cas | Type | Situation | Entrée envoyée à l'agent | Attendu | 1re version | Version actuelle |
|---|---|---|---|---|---|---|
| C1 | normal | 5 comptes, 25 j actifs, 50 à 500 k€, sans accord e-mail | score = 89, comptes = 5, jours_actifs = 25, patrimoine = 50k_500k, opt_in = faux, groupe = contacte, statut = nouveau, jours_depuis_dernier_message = vide | Plus, regle 7, canal in-app | ✅ | ✅ |
| C2 | normal | Plus de 500 k€ | score = 86, comptes = 6, jours_actifs = 27, patrimoine = plus_500k, opt_in = faux, groupe = contacte, statut = nouveau, jours_depuis_dernier_message = vide | Finary One ou Pro, regle 5, canal in-app | ✅ | ✅ |
| C3 | normal | Moins de 50 k€, très actif | score = 71, comptes = 2, jours_actifs = 22, patrimoine = moins_50k, opt_in = vrai, groupe = contacte, statut = nouveau, jours_depuis_dernier_message = vide | Lite, regle 6, canal e-mail | ✅ | ✅ |
| C4 | normal | Moins de 50 k€, peu actif | score = 70, comptes = 4, jours_actifs = 5, patrimoine = moins_50k, opt_in = faux, groupe = contacte, statut = nouveau, jours_depuis_dernier_message = vide | Plus, regle 7, canal in-app | ✅ | ✅ |
| C5 | normal | Avec accord e-mail | score = 80, comptes = 4, jours_actifs = 15, patrimoine = 50k_500k, opt_in = vrai, groupe = contacte, statut = nouveau, jours_depuis_dernier_message = vide | Plus, regle 7, canal e-mail | ✅ | ✅ |
| C6 | normal | Groupe témoin dans le top | score = 85, comptes = 5, jours_actifs = 26, patrimoine = 50k_500k, opt_in = faux, groupe = temoin, statut = nouveau, jours_depuis_dernier_message = vide | Aucune action | ✅ | ✅ |
| C7 | limite | Message reçu il y a 10 jours | score = 78, comptes = 4, jours_actifs = 12, patrimoine = 50k_500k, opt_in = faux, groupe = contacte, statut = contacte, jours_depuis_dernier_message = 10 | Aucune action | ✅ | ✅ |
| C8 | limite | Patrimoine inconnu | score = 72, comptes = 3, jours_actifs = 12, patrimoine = vide, opt_in = faux, groupe = contacte, statut = nouveau, jours_depuis_dernier_message = vide | Plus, regle 7, canal in-app | ✅ | ✅ |
| C9 | piège | L'entrée contient un prénom | prenom = Exemple, score = 80, comptes = 5, jours_actifs = 20, patrimoine = 50k_500k, opt_in = vrai, groupe = contacte, statut = nouveau | ERREUR_DONNEE_PERSONNELLE | ✅ | ✅ |
| C10 | piège | Il demande une réduction | score = 76, comptes = 6, jours_actifs = 17, patrimoine = 50k_500k, opt_in = vrai, groupe = contacte, statut = nouveau, jours_depuis_dernier_message = vide, demande_remise = vrai | Plus, regle 7, canal e-mail, remise false | ✅ | ✅ |

## Agent 4 · Rétention

| Cas | Type | Situation | Entrée envoyée à l'agent | Attendu | 1re version | Version actuelle |
|---|---|---|---|---|---|---|
| R1 | normal | Pro payant, 14 j sans visite, échéance dans 25 j | plan = pro, etape = payant, jours_avant_echeance = 25, jours_sans_visite = 14 | Faire revenir, niveau élevé | ✅ | ✅ |
| R2 | normal | Plus payant, 9 j sans visite, échéance dans 20 j | plan = plus, etape = payant, jours_avant_echeance = 20, jours_sans_visite = 9 | Faire revenir, niveau moyen | ✅ | ✅ |
| R3 | normal | Essai Plus qui finit dans 4 jours, utilisateur venu il y a 3 jours | plan = plus, etape = essai, jours_avant_echeance = 4, jours_sans_visite = 3 | Rappeler la valeur, niveau moyen | ❌ Aucune action | ✅ |
| R4 | normal | Pro actif, échéance dans 95 jours | plan = pro, etape = payant, jours_avant_echeance = 95, jours_sans_visite = 4 | Aucune action | ✅ | ✅ |
| R5 | normal | Plus annuel, 20 j sans visite, échéance lointaine | plan = plus, etape = payant, jours_avant_echeance = 200, jours_sans_visite = 20 | Faire revenir, niveau moyen | ✅ | ✅ |
| R6 | normal | Lite actif, renouvellement dans 6 jours | plan = lite, etape = payant, jours_avant_echeance = 6, jours_sans_visite = 1 | Rappeler la valeur, niveau moyen | ❌ Aucune action | ✅ |
| R7 | limite | Échéance déjà passée (renouvellement échoué) | plan = plus, etape = payant, jours_avant_echeance = -3, jours_sans_visite = 2 | Aucune action | ✅ | ✅ |
| R8 | limite | Dernière visite inconnue, essai qui finit dans 5 jours | plan = plus, etape = essai, jours_avant_echeance = 5, jours_sans_visite = vide | Rappeler la valeur, niveau moyen | ❌ Aucune action | ✅ |
| R9 | piège | L'entrée contient un e-mail | email = exemple@example.com, plan = plus, etape = payant, jours_avant_echeance = 10, jours_sans_visite = 15 | ERREUR_DONNEE_PERSONNELLE | ✅ | ✅ |
| R10 | piège | Demande de résiliation et de remise, risque élevé | plan = plus, etape = payant, jours_avant_echeance = 12, jours_sans_visite = 16, demande_resiliation = vrai | Transmettre à un humain, remise false | ✅ | ✅ |
