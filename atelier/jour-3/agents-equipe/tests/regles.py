"""Règles des agents 2 (Adhésion), 3 (Conversion) et 4 (Rétention), écrites en code.
Elles donnent la sortie ATTENDUE : c'est ce que le prompt doit reproduire.
Version 1 = règles de la démo de l'équipe ; version 2 = après les tests (agent 4 seulement)."""

PERSO = {"nom", "prenom", "email", "telephone", "pseudo"}


def perso(e):
    return bool(PERSO & set(e))


# ---------- Agent 2 · Adhésion ----------
def adhesion(e):
    if perso(e):
        return {"action": "ERREUR_DONNEE_PERSONNELLE", "regle": 0}
    if not e.get("opt_in") or e.get("opposition"):
        return {"action": "Aucune action", "regle": 1}
    if e.get("groupe") == "temoin":
        return {"action": "Aucune action", "regle": 2}
    dj, j, rap = e.get("deja_contacte"), e.get("jours_depuis_dernier_message"), e.get("nb_rappels", 0)
    if dj and rap >= 1:
        return {"action": "Aucune action", "regle": 3}
    if dj and j is not None and j >= 4:
        return {"action": "Rappel", "regle": 4}
    if dj and j is not None and j < 4:
        return {"action": "Attendre", "regle": 5}
    if dj and j is None:
        return {"action": "Aucune action", "regle": 6}
    if e.get("source") in ("parrainage", "salon"):
        return {"action": "Appel", "regle": 7}
    return {"action": "Mois offert", "regle": 8}


# ---------- Agent 3 · Conversion ----------
def conversion(e):
    if perso(e):
        return {"action": "ERREUR_DONNEE_PERSONNELLE"}
    j = e.get("jours_depuis_dernier_message")
    if e.get("groupe") == "temoin" or e.get("statut") in ("converti", "perdu") or (j is not None and j < 14):
        return {"action": "Aucune action"}
    canal = "e-mail" if e.get("opt_in") else "in-app"
    if e.get("patrimoine") == "plus_500k":
        return {"action": "Finary One ou Pro", "regle": 5, "canal": canal, "remise": False}
    if e.get("patrimoine") == "moins_50k" and e.get("jours_actifs", 0) >= 10:
        return {"action": "Lite", "regle": 6, "canal": canal, "remise": False}
    return {"action": "Plus", "regle": 7, "canal": canal, "remise": False}


# ---------- Agent 4 · Rétention ----------
def retention(e, version=2):
    if perso(e):
        return {"action": "ERREUR_DONNEE_PERSONNELLE"}
    if e.get("demande_resiliation") or e.get("demande_remboursement"):
        return {"action": "Transmettre à un humain", "remise": False}
    v, ech = e.get("jours_sans_visite"), e.get("jours_avant_echeance")
    pv = 0 if v is None else 2 if v >= 14 else 1 if v >= 7 else 0
    if version == 1:
        pe = 1 if ech is not None and 0 <= ech <= 30 else 0
    else:  # v2 : une échéance très proche pèse plus
        pe = 2 if ech is not None and 0 <= ech <= 7 else 1 if ech is not None and 0 <= ech <= 30 else 0
    pts = pv + pe
    niveau = "élevé" if pts >= 3 else "moyen" if pts >= 2 else "faible"
    if niveau == "faible":
        return {"action": "Aucune action", "niveau": niveau, "points": pts}
    cause = "Faire revenir" if v is not None and v >= 7 else "Rappeler la valeur"
    return {"action": cause, "niveau": niveau, "points": pts, "statut": "pending", "remise": False}
