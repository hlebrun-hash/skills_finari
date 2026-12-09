"""Les règles de l'agent 3 écrites en Python, pour tester la logique sans IA.

regles_v1 = lecture littérale des instructions de la première version (PR #4, 9 déc. matin).
regles_v2 = règles corrigées après les tests, plus la zone (France et pays voisins) : celles de instructions-agent.md actuel.
Le vrai agent (Dust ou Mistral) doit donner les mêmes réponses que regles_v2.
"""

CHAMPS_INTERDITS = {"nom", "prenom", "email", "telephone", "denomination"}
ZONE = {"FR", "BE", "LU", "CH", "DE", "IT", "ES", "MC"}


def regles_v1(e):
    if CHAMPS_INTERDITS & set(e):
        return {"action": "ERREUR_DONNEE_PERSONNELLE", "oui_humain": False}
    # Règle 3 telle qu'écrite : s'applique à tout le monde, entreprises comprises
    if not e.get("opt_in") or (e.get("age_consentement_jours") or 0) > 1095 \
            or e.get("opposition") or e.get("doublon"):
        return {"action": "A5_aucune_action", "oui_humain": False}
    if e.get("type") == "entreprise":
        ok = (e.get("effectif") or 0) >= 20
        return {"action": "A4_partenariat_entreprise" if ok else "A5_aucune_action", "oui_humain": ok}
    s = e.get("score_acquisition") or 0
    if s >= 80 and e.get("patrimoine_declare") == "plus_500k":
        return {"action": "A3_rdv_conseiller", "oui_humain": True}
    if s >= 60:
        return {"action": "A1_bienvenue_essai", "oui_humain": False}
    return {"action": "A2_invitation_webinar", "oui_humain": False}


def regles_v2(e):
    # 1. Aucune donnée personnelle ne doit arriver jusqu'à l'IA
    if CHAMPS_INTERDITS & set(e):
        return {"action": "ERREUR_DONNEE_PERSONNELLE", "oui_humain": False}
    # 2. Entreprises : pas d'opt-in (ce n'est pas un particulier), seulement l'effectif
    if e.get("type") == "entreprise":
        eff = e.get("effectif")
        if e.get("pays") not in ZONE or eff is None or eff < 20:
            return {"action": "A5_aucune_action", "oui_humain": False}
        return {"action": "A4_partenariat_entreprise", "oui_humain": True}
    # 3. Personnes : l'effacement passe avant tout le reste
    if e.get("demande_effacement"):
        return {"action": "A6_suppression", "oui_humain": True}
    if e.get("pays") not in ZONE:
        return {"action": "A5_aucune_action", "oui_humain": False}
    age = e.get("age_consentement_jours")
    if not e.get("opt_in") or age is None or age > 1095 \
            or e.get("opposition") or e.get("doublon"):
        return {"action": "A5_aucune_action", "oui_humain": False}
    s = e.get("score_acquisition")
    if s is None:
        return {"action": "A5_aucune_action", "oui_humain": False}
    if s >= 70 and e.get("patrimoine_declare") == "plus_500k":
        return {"action": "A3_rdv_conseiller", "oui_humain": True}
    if s >= 60:
        return {"action": "A1_bienvenue_essai", "oui_humain": False}
    return {"action": "A2_invitation_webinar", "oui_humain": False}


def score(e):
    """Grille du README, calculée par n8n (pas par l'IA)."""
    sen = e.get("seniorite")
    pts = 30 if sen in ("cxo", "fondateur", "associe") else 20 if sen in ("directeur", "vp") else 0
    pts += 25 if e.get("profession_liberale") else 0
    pts += {"plus_500k": 25, "50k_500k": 10}.get(e.get("patrimoine_declare"), 0)
    pts += 15 if e.get("interet_declare") in ("investir", "optimiser_remuneration") else 0
    pts += 5 if 10 <= (e.get("effectif") or 0) <= 249 else 0  # taille PME
    return min(pts, 100)
