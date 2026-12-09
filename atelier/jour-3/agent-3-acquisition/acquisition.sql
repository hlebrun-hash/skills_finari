-- =====================================================================
-- Agent 3 · Acquisition haut patrimoine · ajouts Supabase
-- À lancer APRÈS atelier/jour-2/supabase/schema.sql. N'efface rien du jour 2.
-- Données d'exemple fictives.
-- =====================================================================

drop table if exists action_acquisition, lead_acquisition, entreprise_cible cascade;
drop function if exists calcul_score_acquisition(text, boolean, tranche_patrimoine, text, int);

-- 0. La grille de score du README, en un seul endroit. n8n l'appelle, l'IA ne la touche pas.
create function calcul_score_acquisition(seniorite text, profession_liberale boolean,
       patrimoine tranche_patrimoine, interet text, effectif int) returns int
language sql immutable as $$
  select least(100,
      case when seniorite in ('cxo','fondateur','associe') then 30
           when seniorite in ('directeur','vp') then 20 else 0 end
    + case when profession_liberale then 25 else 0 end
    + case patrimoine when 'plus_500k' then 25 when '50k_500k' then 10 else 0 end
    + case when interet in ('investir','optimiser_remuneration') then 15 else 0 end
    + case when coalesce(effectif,0) >= 10 then 5 else 0 end)
$$;

-- 1. Ce que le formulaire LinkedIn (ou un partenaire) nous apprend sur un lead,
--    avec la preuve de son accord. 1 ligne par lead. Le score vit ici car la table
--    lead n'a pas de champ score (n8n le calcule, Dust ne le touche pas).
create table lead_acquisition (
  id_lead_acquisition    uuid primary key default gen_random_uuid(),
  id_lead                uuid not null unique references lead(id_lead) on delete cascade,
  campagne               text not null,          -- ex. « LI-bilan-dirigeant-T1 »
  texte_consentement     text not null,          -- la phrase exacte cochée par la personne
  date_consentement      timestamptz not null,
  opposition             boolean not null default false,  -- désinscription
  demande_effacement     boolean not null default false,  -- « supprimez mes données »
  demande_remise         boolean not null default false,  -- tiré du texte libre par n8n (le texte ne va pas à l'IA)
  seniorite              text,                    -- cxo, fondateur, associe, directeur, vp, autre
  profession_liberale    boolean not null default false,
  patrimoine_declare     tranche_patrimoine,      -- liste du jour 2
  interet_declare        text,                    -- investir, optimiser_remuneration, suivre…
  effectif_entreprise    int,                     -- taille de l'entreprise déclarée
  score_acquisition      int check (score_acquisition between 0 and 100)
);

-- 2. Entreprises cibles pour les partenariats (aucune personne, aucun nom de dirigeant).
create table entreprise_cible (
  siren            text primary key,
  denomination     text not null,
  secteur          text,
  effectif         int,
  source           text not null default 'api_recherche_entreprises',
  statut           text not null default 'nouveau' check (statut in ('nouveau','brouillon_pret','envoye','refus','partenaire'))
);

-- 3. Journal des décisions de l'agent (pour le taux de réussite et le contrôle humain).
create table action_acquisition (
  id_action        uuid primary key default gen_random_uuid(),
  id_lead          uuid references lead(id_lead) on delete cascade,
  siren            text references entreprise_cible(siren) on delete cascade,
  action           text not null check (action in ('A1_bienvenue_essai','A2_invitation_webinar','A3_rdv_conseiller',
                                                   'A4_partenariat_entreprise','A5_aucune_action','A6_suppression')),
  raison           text not null,
  oui_humain_requis boolean not null default false,
  valide_par       text,                          -- qui a dit oui
  groupe_temoin    boolean not null default false,
  date_action      timestamptz not null default now(),
  check (id_lead is not null or siren is not null)
);

-- 4. Exemple fictif
insert into lead (id_lead, email, prenom, source, statut, opt_in_marketing, interet) values
  ('aaaa0000-0000-0000-0000-000000000001','dirigeante@example.com','Exemple','linkedin_leadgen','nouveau', true, 'bilan dirigeant');
insert into lead_acquisition (id_lead, campagne, texte_consentement, date_consentement, seniorite, patrimoine_declare, interet_declare, effectif_entreprise, score_acquisition) values
  ('aaaa0000-0000-0000-0000-000000000001','LI-bilan-dirigeant-T1',
   'J''accepte que Finary me contacte par e-mail au sujet de ses offres.', now()-interval '2 days',
   'cxo','plus_500k','optimiser_remuneration', 50, calcul_score_acquisition('cxo', false, 'plus_500k', 'optimiser_remuneration', 50));
insert into entreprise_cible (siren, denomination, secteur, effectif) values
  ('000000001','Cabinet Exemple Expertise','expertise comptable', 45);

-- 5. Vue : leads que l'agent peut traiter (le filtre de conformité vit dans la base, pas dans l'IA)
create or replace view leads_acquisition_contactables as
select l.id_lead, a.seniorite, a.profession_liberale, a.patrimoine_declare, a.score_acquisition,
       (now()::date - a.date_consentement::date) as age_consentement_jours
from lead l
join lead_acquisition a on a.id_lead = l.id_lead
where l.opt_in_marketing
  and not a.opposition
  and not a.demande_effacement
  and a.date_consentement >= now() - interval '3 years'
  and l.id_utilisateur is null;          -- pas déjà inscrit (sinon agent 2)
