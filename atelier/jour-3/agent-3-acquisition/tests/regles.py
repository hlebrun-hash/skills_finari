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
        if e.get("pays") not in ZONE or eff is None or eff < 20 \
                or e.get("categorie", "PME") != "PME" or e.get("opposition_prospection"):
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


# ---------------------------------------------------------------------------
# Commentaires YouTube / Instagram / TikTok (ajout du 9 déc. après-midi)
# n8n lit le texte, en tire des signaux vrai/faux, puis jette le texte et le pseudo.
# L'IA ne reçoit que l'id du commentaire et ces signaux.
# ---------------------------------------------------------------------------
import re
import unicodedata

MOTS = {
    "dirigeant": ["ma boite", "une boite", "associes", "mon entreprise", "ma societe", "chef d'entreprise", "holding", "dividende",
                  "ceo", "fondateur", "gerant", "dirigeant", "mes salaries", "tns", "remuneration du dirigeant"],
    "patrimoine": ["ifi", "sci", "assurance vie", "assurance-vie", "locatif", "pea plein", "patrimoine",
                   "per", "million", "1m"],
    "intention": ["prix", "combien coute", "combien ca coute", "abonnement", "finary plus", "version payante",
                  "essai", "ca vaut le coup", "s'inscrire"],
    "support": ["synchro", "bug", "ne marche pas", "ne fonctionne pas", "connexion", "plante"],
    "negatif": ["arnaque", "nul", "escroc", "http", "gagnez", "crypto gratuit"],
    "mineur": ["lycee", "college", "j'ai 15 ans", "j'ai 16 ans", "j'ai 17 ans", "mes parents", "argent de poche"],
    "opposition": ["ne me repondez plus", "arretez de me repondre", "stop pub", "laissez-moi"],
}
LANGUES_ZONE = {"fr", "nl", "de", "it", "es"}


def _normal(t):
    t = unicodedata.normalize("NFKD", t.lower()).encode("ascii", "ignore").decode()
    return " " + re.sub(r"\s+", " ", t) + " "


def _contient(t, mot):
    # Mot entier seulement (pluriel accepté) : sinon « per » est trouvé dans « super » (bug trouvé par le test K7)
    return re.search(r"(?<![a-z0-9])" + re.escape(mot.strip()) + r"(?:s|x)?(?![a-z0-9])", t) is not None


def signaux_commentaire(texte, compte_pro=False):
    t = _normal(texte)
    s = {f"signal_{k}": any(_contient(t, m) for m in v) for k, v in MOTS.items()}
    s["compte_pro"] = bool(compte_pro)
    s["score_commentaire"] = min(100, 40 * s["signal_dirigeant"] + 30 * s["signal_patrimoine"]
                                 + 20 * s["signal_intention"] + 10 * s["compte_pro"])
    return s


def regles_commentaire(e):
    if CHAMPS_INTERDITS & set(e) or "texte" in e or "pseudo" in e:
        return {"action": "ERREUR_DONNEE_PERSONNELLE", "oui_humain": False}
    if e.get("signal_mineur") or e.get("signal_opposition") or e.get("deja_repondu") or e.get("signal_negatif"):
        return {"action": "C5_ignorer", "oui_humain": False}
    if e.get("signal_support"):
        return {"action": "C3_vers_support", "oui_humain": False}
    if e.get("langue") not in LANGUES_ZONE:
        return {"action": "C5_ignorer", "oui_humain": False}
    s = e.get("score_commentaire")
    if s is None:
        return {"action": "C5_ignorer", "oui_humain": False}
    if s >= 70 and e.get("plateforme") == "instagram" and (e.get("age_jours") or 99) <= 7:
        return {"action": "C2_message_prive", "oui_humain": True}
    if s >= 40:
        return {"action": "C1_reponse_publique", "oui_humain": False}
    return {"action": "C5_ignorer", "oui_humain": False}


_regles_v2_personnes = regles_v2


def regles_v2(e):  # noqa: F811  (aiguillage par type)
    if e.get("type") == "commentaire":
        return regles_commentaire(e)
    return _regles_v2_personnes(e)


# ---------------------------------------------------------------------------
# Pré-filtre des entreprises (n8n), ajouté après le test sur de vraies données
# de l'API Recherche d'entreprises (9 déc.). Une entreprise exclue n'arrive pas à l'IA.
# ---------------------------------------------------------------------------
TRANCHE_EFFECTIF_MIN = {"11": 10, "12": 20, "21": 50, "22": 100, "31": 200}


def filtre_entreprise(e):
    """Renvoie la raison d'exclusion, ou None si l'entreprise peut être proposée à l'agent."""
    if e.get("categorie") != "PME":
        return "pas une PME (ETI, grand groupe ou inconnu)"
    if e.get("nature_juridique") == "1000":
        return "entrepreneur individuel (son nom est une donnée personnelle)"
    if e.get("est_association") == "true" or str(e.get("nature_juridique", "")).startswith("92"):
        return "association"
    if e.get("statut_diffusion") != "O":
        return "diffusion partielle"
    if e.get("opposition_diffusion_commerciale") == "true":
        return "opposée à la prospection commerciale"
    return None
