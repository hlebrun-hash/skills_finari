-- =====================================================================
-- Agent 3 · Acquisition haut patrimoine · ajouts Supabase
-- À lancer APRÈS atelier/jour-2/supabase/schema.sql. N'efface rien du jour 2.
-- Données d'exemple fictives.
-- =====================================================================

drop view  if exists agent3_resultat, agent3_resultat_mensuel cascade;
drop view  if exists agent3_resultat_par_canal, agent3_a_traiter cascade;
drop table if exists action_acquisition, commentaire_social, lead_acquisition, entreprise_cible cascade;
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
    + case when effectif between 10 and 249 then 5 else 0 end)   -- taille PME
$$;

-- 1. Ce que le formulaire LinkedIn (ou un partenaire) nous apprend sur un lead,
--    avec la preuve de son accord. 1 ligne par lead. Le score vit ici car la table
--    lead n'a pas de champ score (n8n le calcule, Dust ne le touche pas).
create table lead_acquisition (
  id_lead_acquisition    uuid primary key default gen_random_uuid(),
  id_lead                uuid not null unique references lead(id_lead) on delete cascade,
  campagne               text not null,          -- ex. « LI-bilan-dirigeant-T1-BE-fr »
  canal_agent            text not null default 'linkedin_ads' check (canal_agent in
                           ('linkedin_ads','commentaire_youtube','commentaire_instagram','commentaire_tiktok','partenaire')),
  pays                   text not null check (pays in ('FR','BE','LU','CH','DE','IT','ES','MC')),  -- zone de l'agent
  groupe_temoin          boolean not null default false,  -- 20 % tirés au sort par n8n : e-mail standard seulement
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
  numero_entreprise text primary key,            -- SIREN (FR), n° BCE (BE), IDE (CH)…
  pays             text not null check (pays in ('FR','BE','LU','CH','DE','IT','ES','MC')),
  denomination     text not null,               -- jamais envoyée à l'IA
  secteur          text,
  effectif         int,
  source           text not null,               -- api_recherche_entreprises, bce_open_data, zefix…
  categorie        text,                        -- catégorie INSEE : PME, ETI, GE (seules les PME passent)
  opposition_prospection boolean not null default false,  -- « opposition à la diffusion commerciale » de l'API
  statut           text not null default 'nouveau' check (statut in ('nouveau','brouillon_pret','envoye','refus','partenaire'))
);

-- 2 bis. Commentaires sous les contenus Finary (YouTube, Instagram, TikTok), lus par les API officielles.
--        Ni pseudo ni texte : n8n les lit, en tire les signaux, puis les jette.
create table commentaire_social (
  id_commentaire     text primary key,            -- id donné par la plateforme (sert à répondre)
  plateforme         text not null check (plateforme in ('youtube','instagram','tiktok')),
  id_contenu         text not null,               -- la vidéo ou le post Finary
  date_commentaire   timestamptz not null,
  langue             text,
  signal_dirigeant   boolean not null default false,
  signal_patrimoine  boolean not null default false,
  signal_intention   boolean not null default false,
  signal_support     boolean not null default false,
  signal_negatif     boolean not null default false,
  signal_mineur      boolean not null default false,
  signal_opposition  boolean not null default false,
  compte_pro         boolean not null default false,  -- seulement si l'API le renvoie
  score_commentaire  int generated always as (least(100,
                       40 * signal_dirigeant::int + 30 * signal_patrimoine::int
                     + 20 * signal_intention::int + 10 * compte_pro::int)) stored,
  action             text check (action in ('C1_reponse_publique','C2_message_prive','C3_vers_support','C5_ignorer')),
  id_lead            uuid references lead(id_lead) on delete set null  -- rempli si la personne remplit ensuite le formulaire
);

-- 3. Journal des décisions de l'agent (pour le taux de réussite et le contrôle humain).
create table action_acquisition (
  id_action        uuid primary key default gen_random_uuid(),
  id_lead          uuid references lead(id_lead) on delete cascade,
  numero_entreprise text references entreprise_cible(numero_entreprise) on delete cascade,
  id_commentaire   text references commentaire_social(id_commentaire) on delete cascade,
  action           text not null check (action in ('A1_bienvenue_essai','A2_invitation_webinar','A3_rdv_conseiller',
                                                   'A4_partenariat_entreprise','A5_aucune_action','A6_suppression',
                                                   'C1_reponse_publique','C2_message_prive','C3_vers_support','C5_ignorer')),
  raison           text not null,
  oui_humain_requis boolean not null default false,
  valide_par       text,                          -- qui a dit oui
  date_action      timestamptz not null default now(),
  check (id_lead is not null or numero_entreprise is not null or id_commentaire is not null)
);

-- 4. Exemple fictif
insert into lead (id_lead, email, prenom, source, statut, opt_in_marketing, interet) values
  ('aaaa0000-0000-0000-0000-000000000001','dirigeante@example.com','Exemple','linkedin_leadgen','nouveau', true, 'bilan dirigeant');
insert into lead_acquisition (id_lead, campagne, pays, texte_consentement, date_consentement, seniorite, patrimoine_declare, interet_declare, effectif_entreprise, score_acquisition) values
  ('aaaa0000-0000-0000-0000-000000000001','LI-bilan-dirigeant-T1-FR','FR',
   'J''accepte que Finary me contacte par e-mail au sujet de ses offres.', now()-interval '2 days',
   'cxo','plus_500k','optimiser_remuneration', 50, calcul_score_acquisition('cxo', false, 'plus_500k', 'optimiser_remuneration', 50));
insert into entreprise_cible (numero_entreprise, pays, denomination, secteur, effectif, source) values
  ('000000001','FR','Cabinet Exemple Expertise','expertise comptable', 45, 'api_recherche_entreprises');

-- 5. Vue : leads que l'agent peut traiter (le filtre de conformité vit dans la base, pas dans l'IA)
create or replace view leads_acquisition_contactables as
select l.id_lead, a.pays, a.groupe_temoin, a.seniorite, a.profession_liberale, a.patrimoine_declare, a.score_acquisition,
       (now()::date - a.date_consentement::date) as age_consentement_jours
from lead l
join lead_acquisition a on a.id_lead = l.id_lead
where l.opt_in_marketing
  and not a.opposition
  and not a.demande_effacement
  and a.date_consentement >= now() - interval '3 years'
  and l.id_utilisateur is null;          -- pas déjà inscrit (sinon agent 2)


-- 6. LE RÉSULTAT POUR LE FRONT : l'agent d'hector marche-t-il ?
--    Nouveaux utilisateurs inscrits depuis le lancement (1er consentement enregistré),
--    en 3 groupes : venus de l'agent, groupe témoin (même cible, e-mail standard seulement), autres.
--    Seuils du verdict = hypothèses du brief (30 utilisateurs minimum, +5 points).
create view agent3_resultat as
with lancement as (
  select min(date_consentement)::date as date_lancement from lead_acquisition
), nouveaux as (
  select u.id_utilisateur, p.payant,
         case when exists (select 1 from lead l join lead_acquisition a on a.id_lead = l.id_lead
                           where l.id_utilisateur = u.id_utilisateur and not a.groupe_temoin) then 'agent'
              when exists (select 1 from lead l join lead_acquisition a on a.id_lead = l.id_lead
                           where l.id_utilisateur = u.id_utilisateur and a.groupe_temoin) then 'temoin'
              else 'autres' end as groupe
  from utilisateur u
  join plan p on p.code = u.plan_actuel
  where u.date_inscription >= (select date_lancement from lancement)
), chiffres as (
  select count(*) filter (where groupe = 'agent')                  as nouveaux_agent,
         count(*) filter (where groupe = 'agent' and payant)       as payants_agent,
         count(*) filter (where groupe = 'temoin')                 as nouveaux_temoin,
         count(*) filter (where groupe = 'temoin' and payant)      as payants_temoin,
         count(*) filter (where groupe = 'autres')                 as nouveaux_autres,
         count(*) filter (where groupe = 'autres' and payant)      as payants_autres
  from nouveaux
), taux as (
  select c.*,
         round(100.0 * payants_agent  / nullif(nouveaux_agent, 0), 1)  as taux_agent_pct,
         round(100.0 * payants_temoin / nullif(nouveaux_temoin, 0), 1) as taux_temoin_pct,
         round(100.0 * payants_autres / nullif(nouveaux_autres, 0), 1) as taux_autres_pct
  from chiffres c
)
select (select date_lancement from lancement) as date_lancement,
       payants_agent as nouveaux_payants_agent,            -- la métrique de l'agent
       nouveaux_agent, taux_agent_pct,
       nouveaux_autres, taux_autres_pct,
       taux_agent_pct - taux_autres_pct as ecart_points,
       nouveaux_temoin, taux_temoin_pct,
       case when nouveaux_agent < 30 or taux_autres_pct is null then 'Trop tôt'
            when taux_agent_pct - taux_autres_pct >= 5 then 'L''agent marche'
            when taux_agent_pct - taux_autres_pct > 0  then 'Pas de différence'
            else 'L''agent ne marche pas' end as verdict
from taux;

-- 7. Le même chiffre mois par mois (pour une courbe dans le front)
create view agent3_resultat_mensuel as
select date_trunc('month', u.date_inscription)::date as mois,
       case when a.id_lead is null then 'autres' when a.groupe_temoin then 'temoin' else 'agent' end as groupe,
       count(distinct u.id_utilisateur) as nouveaux,
       count(distinct u.id_utilisateur) filter (where p.payant) as payants,
       round(100.0 * count(distinct u.id_utilisateur) filter (where p.payant)
             / nullif(count(distinct u.id_utilisateur), 0), 1) as taux_pct
from utilisateur u
join plan p on p.code = u.plan_actuel
left join lead l on l.id_utilisateur = u.id_utilisateur
left join lead_acquisition a on a.id_lead = l.id_lead
where u.date_inscription >= (select min(date_consentement)::date from lead_acquisition)
group by 1, 2
order by 1, 2;

-- 8. Le même verdict par canal de l'agent (LinkedIn, commentaires YouTube, Instagram, TikTok…)
--    Un commentateur compte pour l'agent quand il a rempli le formulaire (lead_acquisition.canal_agent).
create view agent3_resultat_par_canal as
with lancement as (select min(date_consentement)::date as d from lead_acquisition),
autres as (
  select round(100.0 * count(*) filter (where p.payant) / nullif(count(*), 0), 1) as taux_autres_pct
  from utilisateur u join plan p on p.code = u.plan_actuel
  where u.date_inscription >= (select d from lancement)
    and not exists (select 1 from lead l join lead_acquisition a on a.id_lead = l.id_lead
                    where l.id_utilisateur = u.id_utilisateur)
)
select a.canal_agent,
       count(distinct u.id_utilisateur) as nouveaux,
       count(distinct u.id_utilisateur) filter (where p.payant) as nouveaux_payants,
       round(100.0 * count(distinct u.id_utilisateur) filter (where p.payant)
             / nullif(count(distinct u.id_utilisateur), 0), 1) as taux_pct,
       (select taux_autres_pct from autres) as taux_autres_pct,
       round(100.0 * count(distinct u.id_utilisateur) filter (where p.payant)
             / nullif(count(distinct u.id_utilisateur), 0), 1) - (select taux_autres_pct from autres) as ecart_points
from lead_acquisition a
join lead l on l.id_lead = a.id_lead
join utilisateur u on u.id_utilisateur = l.id_utilisateur
join plan p on p.code = u.plan_actuel
where not a.groupe_temoin and u.date_inscription >= (select d from lancement)
group by a.canal_agent
order by nouveaux_payants desc;

-- 9. Ce que l'agent Dust reçoit : une ligne par élément à traiter, déjà anonymisée.
--    Colonne entree = le JSON exact des instructions (jamais de nom, e-mail, pseudo ni texte).
--    n8n la lit (ou la copie dans le Google Sheet que Dust lit), puis écrit la réponse dans action_acquisition.
create view agent3_a_traiter as
select a.id_lead::text as id, 'personne' as type,
       jsonb_build_object('id_lead', a.id_lead, 'type', 'personne', 'pays', a.pays, 'source', l.source,
         'opt_in', l.opt_in_marketing, 'age_consentement_jours', (now()::date - a.date_consentement::date),
         'doublon', l.id_utilisateur is not null, 'opposition', a.opposition,
         'demande_effacement', a.demande_effacement, 'demande_remise', a.demande_remise,
         'seniorite', a.seniorite, 'profession_liberale', a.profession_liberale,
         'patrimoine_declare', a.patrimoine_declare, 'interet_declare', a.interet_declare,
         'effectif', a.effectif_entreprise, 'score_acquisition', a.score_acquisition) as entree
from lead_acquisition a join lead l on l.id_lead = a.id_lead
where not a.groupe_temoin
  and not exists (select 1 from action_acquisition x where x.id_lead = a.id_lead)
union all
select e.numero_entreprise, 'entreprise',
       jsonb_build_object('numero_entreprise', e.numero_entreprise, 'type', 'entreprise', 'pays', e.pays,
         'secteur', e.secteur, 'effectif', e.effectif)
from entreprise_cible e
where e.statut = 'nouveau' and coalesce(e.categorie, 'PME') = 'PME' and not e.opposition_prospection
union all
select c.id_commentaire, 'commentaire',
       jsonb_build_object('id_commentaire', c.id_commentaire, 'type', 'commentaire', 'plateforme', c.plateforme,
         'langue', c.langue, 'age_jours', (now()::date - c.date_commentaire::date),
         'deja_repondu', false, 'signal_dirigeant', c.signal_dirigeant, 'signal_patrimoine', c.signal_patrimoine,
         'signal_intention', c.signal_intention, 'signal_support', c.signal_support, 'signal_negatif', c.signal_negatif,
         'signal_mineur', c.signal_mineur, 'signal_opposition', c.signal_opposition, 'compte_pro', c.compte_pro,
         'score_commentaire', c.score_commentaire)
from commentaire_social c
where c.action is null;

-- Utilisation dans le front : select * from agent3_resultat;  select * from agent3_resultat_par_canal;
-- Utilisation par n8n / Dust : select id, type, entree from agent3_a_traiter;
