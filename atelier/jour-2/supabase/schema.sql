-- =====================================================================
-- Finary · CRM maison (Jour 2) · schema.sql
-- Pari : 8 % des utilisateurs paient, objectif 12 % en 2027.
-- Question : quels utilisateurs gratuits vont payer, et quand les atteint-on ?
-- Rejouable : efface puis recrée tout. Données d'exemple fictives (example.com).
-- =====================================================================

-- 0. Remise à zéro
drop view  if exists gratuits_a_payer, taux_payants cascade;
drop table if exists message, changement_plan, abonnement, evenement, compte_connecte, lead, utilisateur, plan cascade;
drop type  if exists plan_finary, plan_payant, canal_acquisition, tranche_patrimoine, type_compte, statut_synchro,
  type_evenement, fonction_visee, plateforme, etape_abonnement, origine_abonnement, periodicite, motif_perte,
  raison_changement, canal_message, sequence_message, resultat_message, statut_lead cascade;

-- 1. Listes de choix (menus déroulants dans Supabase)
create type canal_acquisition  as enum ('youtube','livre','seo','parrainage','affilie','reseaux_sociaux','autre');
create type tranche_patrimoine as enum ('moins_50k','50k_500k','plus_500k');
create type type_compte        as enum ('banque','pea','cto','crypto','assurance_vie','immo','autre');
create type statut_synchro     as enum ('ok','erreur','deconnecte');
create type type_evenement     as enum ('limite_2_synchros','paywall_vu','essai_demarre','rapport_ouvert');
create type fonction_visee     as enum ('historique','frais','projection','dividendes','tri','autre');
create type plateforme         as enum ('ios','android','web');
create type etape_abonnement   as enum ('essai','payant','perdu_en_essai','resilie');
create type origine_abonnement as enum ('reverse_trial','paywall','achat_direct');
create type periodicite        as enum ('mensuel','annuel');
create type motif_perte        as enum ('prix','synchro','pas_assez_de_valeur','autre');
create type raison_changement  as enum ('debut_essai','conversion','fin_essai','resiliation','declassement');
create type canal_message      as enum ('email','push','in_app','support');
create type sequence_message   as enum ('relance_signal','j1','j7','j12_essai','fin_essai','win_back_j30');
create type resultat_message   as enum ('envoye','ouvert','clique','converti');
create type statut_lead        as enum ('nouveau','contacte','qualifie','converti','perdu');

-- 2. L'objet du pari : les offres Finary (référentiel). Remplace l'enum plan_finary.
create table plan (
  code             text primary key,            -- gratuit, lite, plus, pro, one
  nom              text not null,
  payant           boolean not null,            -- compte dans les 8 % → 12 % ?
  prix_annuel      numeric(10,2),               -- € / an
  synchros_max     int,                         -- null = pas de limite connue (hyp.)
  essai_jours      int,
  cible            text,                        -- persona visé
  actif            boolean not null default true
);

-- 3. Les tables
create table utilisateur (
  id_utilisateur        uuid primary key default gen_random_uuid(),
  email                 text unique not null,
  opt_in_marketing      boolean not null default false,
  date_inscription      date not null default current_date,
  canal_acquisition     canal_acquisition,
  tranche_patrimoine    tranche_patrimoine,
  plan_actuel           text not null default 'gratuit' references plan(code),
  date_derniere_visite  date,
  date_aha              date,                   -- date du 3e compte connecté
  score_propension      int check (score_propension between 0 and 100)
);

-- Leads : prospects pas encore inscrits (import de 100 leads à 13:00).
-- Colonnes d'import en texte libre pour que le CSV passe sans erreur de liste.
create table lead (
  id_lead           uuid primary key default gen_random_uuid(),
  email             text not null,
  prenom            text,
  source            text,                       -- youtube, salon, livre, newsletter…
  statut            statut_lead not null default 'nouveau',
  date_creation     timestamptz not null default now(),
  opt_in_marketing  boolean not null default false,
  interet           text,                       -- ex. « essai Plus », « Finary Life »
  id_utilisateur    uuid references utilisateur(id_utilisateur) on delete set null  -- rempli à l'inscription
);

create table compte_connecte (
  id_compte                 uuid primary key default gen_random_uuid(),
  id_utilisateur            uuid not null references utilisateur(id_utilisateur) on delete cascade,
  type_compte               type_compte not null,
  etablissement             text,
  date_connexion            date not null default current_date,
  statut_synchro            statut_synchro not null default 'ok',
  date_derniere_synchro_ok  timestamptz
);

create table evenement (
  id_evenement    uuid primary key default gen_random_uuid(),
  id_utilisateur  uuid not null references utilisateur(id_utilisateur) on delete cascade,
  type            type_evenement not null,
  fonction_visee  fonction_visee,
  date            timestamptz not null default now(),
  plateforme      plateforme
);

create table abonnement (
  id_abonnement        uuid primary key default gen_random_uuid(),
  id_utilisateur       uuid not null references utilisateur(id_utilisateur) on delete cascade,
  plan                 text not null references plan(code) check (plan <> 'gratuit'),
  etape                etape_abonnement not null default 'essai',
  origine              origine_abonnement,
  periodicite          periodicite,
  montant_annuel       numeric(10,2),
  date_fin_essai       date,
  date_renouvellement  date,
  motif_perte          motif_perte
);

create table changement_plan (
  id_changement    uuid primary key default gen_random_uuid(),
  id_utilisateur   uuid not null references utilisateur(id_utilisateur) on delete cascade,
  id_abonnement    uuid references abonnement(id_abonnement) on delete set null,
  ancien_plan      text not null references plan(code),
  nouveau_plan     text not null references plan(code),
  date_changement  timestamptz not null default now(),
  raison           raison_changement
);

create table message (
  id_message      uuid primary key default gen_random_uuid(),
  id_utilisateur  uuid not null references utilisateur(id_utilisateur) on delete cascade,
  id_evenement    uuid references evenement(id_evenement) on delete set null,
  id_abonnement   uuid references abonnement(id_abonnement) on delete set null,
  canal           canal_message not null,
  sequence        sequence_message,
  date_envoi      timestamptz not null default now(),
  resultat        resultat_message not null default 'envoye'
);

-- 4. Index sur les clés étrangères
create index on utilisateur(plan_actuel);
create index on lead(email);
create index on lead(id_utilisateur);
create index on compte_connecte(id_utilisateur);
create index on evenement(id_utilisateur);
create index on abonnement(id_utilisateur);
create index on abonnement(plan);
create index on changement_plan(id_utilisateur);
create index on changement_plan(id_abonnement);
create index on message(id_utilisateur);
create index on message(id_evenement);
create index on message(id_abonnement);

-- 5. Données d'exemple : 5 lignes par table (fictives)
insert into plan (code, nom, payant, prix_annuel, synchros_max, essai_jours, cible) values
  ('gratuit','Gratuit',     false,   0.00,    2, null, 'Le curieux qui démarre'),
  ('lite',   'Lite',        true,   54.99, null, null, 'Petit patrimoine, premier ETF'),
  ('plus',   'Plus',        true,  149.99, null,   14, 'Investisseur autonome (cœur)'),
  ('pro',    'Pro',         true,  349.99, null, null, 'Entrepreneur, mode holding'),
  ('one',    'Finary One',  true,    null, null, null, 'Patrimoine > 500 k€ investis');

insert into utilisateur (id_utilisateur, email, opt_in_marketing, date_inscription, canal_acquisition, tranche_patrimoine, plan_actuel, date_derniere_visite, date_aha, score_propension) values
  ('11111111-0000-0000-0000-000000000001','camille@example.com', true, current_date-20,'youtube',   '50k_500k', 'gratuit',current_date-1, current_date-16, null),
  ('11111111-0000-0000-0000-000000000002','thomas@example.com',  true, current_date-60,'seo',       'moins_50k','gratuit',current_date-3, null,            null),
  ('11111111-0000-0000-0000-000000000003','ines@example.com',    true, current_date-40,'parrainage','50k_500k', 'plus',   current_date,   current_date-35, null),
  ('11111111-0000-0000-0000-000000000004','hugo@example.com',    true, current_date-10,'youtube',   'plus_500k','plus',   current_date-1, current_date-8,  null),
  ('11111111-0000-0000-0000-000000000005','lea@example.com',     true, current_date-90,'affilie',   '50k_500k', 'gratuit',current_date-2, current_date-80, null);

insert into lead (email, prenom, source, statut, date_creation, opt_in_marketing, interet, id_utilisateur) values
  ('camille@example.com','Camille','youtube',   'converti', now()-interval '21 days', true,  'suivi patrimoine','11111111-0000-0000-0000-000000000001'),
  ('julien@example.com', 'Julien', 'newsletter','nouveau',  now()-interval '2 days',  true,  'essai Plus',      null),
  ('sarah@example.com',  'Sarah',  'livre',     'contacte', now()-interval '6 days',  true,  'Finary Life',     null),
  ('marc@example.com',   'Marc',   'salon',     'qualifie', now()-interval '12 days', false, 'Finary One',      null),
  ('nora@example.com',   'Nora',   'youtube',   'perdu',    now()-interval '45 days', true,  'crypto',          null);

insert into compte_connecte (id_utilisateur, type_compte, etablissement, date_connexion, statut_synchro, date_derniere_synchro_ok) values
  ('11111111-0000-0000-0000-000000000001','banque','Banque A',   current_date-19,'ok',    now()-interval '2 hours'),
  ('11111111-0000-0000-0000-000000000001','pea',   'Courtier B', current_date-18,'ok',    now()-interval '3 hours'),
  ('11111111-0000-0000-0000-000000000001','crypto','Plateforme C',current_date-16,'ok',   now()-interval '1 hour'),
  ('11111111-0000-0000-0000-000000000002','banque','Banque D',   current_date-58,'erreur',now()-interval '10 days'),
  ('11111111-0000-0000-0000-000000000004','cto',   'Courtier E', current_date-9, 'erreur',now()-interval '9 days');

insert into evenement (id_evenement, id_utilisateur, type, fonction_visee, date, plateforme) values
  ('33333333-0000-0000-0000-000000000001','11111111-0000-0000-0000-000000000001','limite_2_synchros', null,        now()-interval '1 day',   'ios'),
  ('33333333-0000-0000-0000-000000000002','11111111-0000-0000-0000-000000000001','paywall_vu',       'historique', now()-interval '10 hours','ios'),
  ('33333333-0000-0000-0000-000000000003','11111111-0000-0000-0000-000000000002','rapport_ouvert',   null,         now()-interval '20 days', 'web'),
  ('33333333-0000-0000-0000-000000000004','11111111-0000-0000-0000-000000000004','essai_demarre',    null,         now()-interval '8 days',  'android'),
  ('33333333-0000-0000-0000-000000000005','11111111-0000-0000-0000-000000000005','paywall_vu',       'frais',      now()-interval '3 days',  'web');

insert into abonnement (id_abonnement, id_utilisateur, plan, etape, origine, periodicite, montant_annuel, date_fin_essai, date_renouvellement, motif_perte) values
  ('22222222-0000-0000-0000-000000000001','11111111-0000-0000-0000-000000000003','plus','payant',        'reverse_trial','annuel', 149.99, current_date-21, current_date+344, null),
  ('22222222-0000-0000-0000-000000000002','11111111-0000-0000-0000-000000000004','plus','essai',         'reverse_trial', null,     null,  current_date+6,  null,             null),
  ('22222222-0000-0000-0000-000000000003','11111111-0000-0000-0000-000000000005','plus','perdu_en_essai','paywall',       null,     null,  current_date-66, null,             'prix'),
  ('22222222-0000-0000-0000-000000000004','11111111-0000-0000-0000-000000000002','lite','resilie',       'achat_direct', 'mensuel', 54.99, null,            null,             'pas_assez_de_valeur'),
  ('22222222-0000-0000-0000-000000000005','11111111-0000-0000-0000-000000000003','lite','resilie',       'achat_direct', 'annuel',  54.99, null,            null,             null);

insert into changement_plan (id_utilisateur, id_abonnement, ancien_plan, nouveau_plan, date_changement, raison) values
  ('11111111-0000-0000-0000-000000000003','22222222-0000-0000-0000-000000000005','gratuit','lite',   now()-interval '38 days','conversion'),
  ('11111111-0000-0000-0000-000000000003','22222222-0000-0000-0000-000000000001','lite',   'plus',   now()-interval '21 days','conversion'),
  ('11111111-0000-0000-0000-000000000004','22222222-0000-0000-0000-000000000002','gratuit','plus',   now()-interval '8 days', 'debut_essai'),
  ('11111111-0000-0000-0000-000000000005','22222222-0000-0000-0000-000000000003','gratuit','plus',   now()-interval '80 days','debut_essai'),
  ('11111111-0000-0000-0000-000000000005','22222222-0000-0000-0000-000000000003','plus',   'gratuit',now()-interval '66 days','fin_essai');

insert into message (id_utilisateur, id_evenement, id_abonnement, canal, sequence, date_envoi, resultat) values
  ('11111111-0000-0000-0000-000000000001','33333333-0000-0000-0000-000000000001', null,                                  'email','relance_signal',now()-interval '20 hours','ouvert'),
  ('11111111-0000-0000-0000-000000000004', null,'22222222-0000-0000-0000-000000000002',                                  'push', 'j7',            now()-interval '1 day',   'clique'),
  ('11111111-0000-0000-0000-000000000005', null,'22222222-0000-0000-0000-000000000003',                                  'email','fin_essai',     now()-interval '66 days', 'ouvert'),
  ('11111111-0000-0000-0000-000000000003', null,'22222222-0000-0000-0000-000000000001',                                  'email','j12_essai',     now()-interval '23 days', 'converti'),
  ('11111111-0000-0000-0000-000000000002', null, null,                                                                   'email','win_back_j30',  now()-interval '5 days',  'envoye');

-- 6. Requêtes sauvegardées
-- 6a. Le suivi 8 % → 12 % : payants ÷ actifs 30 jours
create view taux_payants as
select round(100.0 * count(*) filter (where p.payant) / nullif(count(*),0), 2) as taux_pct,
       count(*) filter (where p.payant) as payants,
       count(*) as actifs_30j
from utilisateur u join plan p on p.code = u.plan_actuel
where u.date_derniere_visite >= current_date - 30;

-- 6b. LA question du pari : quels gratuits vont payer, et quand les atteindre ?
-- Score à règles simples (poids = hypothèses à recaler sur la cohorte 2026).
create view gratuits_a_payer as
with f as (
  select u.id_utilisateur, u.email, u.canal_acquisition, u.tranche_patrimoine, u.date_derniere_visite,
         (select count(*) from compte_connecte c where c.id_utilisateur = u.id_utilisateur) as nb_comptes,
         (u.date_aha is not null and u.date_aha <= u.date_inscription + 7) as aha_7j,
         exists (select 1 from evenement e where e.id_utilisateur = u.id_utilisateur and e.type = 'limite_2_synchros') as limite_atteinte,
         exists (select 1 from evenement e where e.id_utilisateur = u.id_utilisateur and e.type = 'paywall_vu' and e.date >= now() - interval '7 days') as paywall_7j,
         exists (select 1 from compte_connecte c where c.id_utilisateur = u.id_utilisateur and c.statut_synchro <> 'ok'
                 and (c.date_derniere_synchro_ok is null or c.date_derniere_synchro_ok < now() - interval '7 days')) as synchro_cassee,
         (select max(e.date) from evenement e where e.id_utilisateur = u.id_utilisateur
            and e.type in ('limite_2_synchros','paywall_vu')) as dernier_signal,
         (select max(m.date_envoi) from message m where m.id_utilisateur = u.id_utilisateur) as dernier_message
  from utilisateur u
  where u.plan_actuel = 'gratuit' and u.opt_in_marketing
)
select email,
       greatest(0, least(100,
         case when aha_7j then 30 else 0 end
       + case when limite_atteinte then 20 else 0 end
       + case when paywall_7j then 15 else 0 end
       + case when tranche_patrimoine = '50k_500k' then 15 else 0 end
       + case when date_derniere_visite >= current_date - 7 then 10 else 0 end
       + case when canal_acquisition in ('youtube','parrainage') then 10 else 0 end
       - case when synchro_cassee then 30 else 0 end)) as score,
       case when synchro_cassee then 'réparer la synchro d''abord'
            when dernier_signal >= now() - interval '48 hours' then 'maintenant (signal < 48 h)'
            when dernier_signal >= now() - interval '7 days' then 'cette semaine'
            else 'attendre un signal' end as quand,
       nb_comptes, dernier_signal, dernier_message,
       (dernier_message is not null and dernier_message >= dernier_signal) as deja_relance
from f
order by score desc;

-- Utilisation : select * from gratuits_a_payer;   select * from taux_payants;
