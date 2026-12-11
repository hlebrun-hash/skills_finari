-- =====================================================================
-- Finary · Forecast au 31 décembre 2026 (exercice du jour 2, 15:15)
-- « Combien de gratuits passent payants d'ici le 31 décembre, en € d'ARR ? »
-- Données : upgrades_raw.csv (30 passages en cours, FICTIFS, générés pour l'exercice).
-- Date de l'exercice : 8 décembre 2026.
-- =====================================================================

-- 1. La table (puis Table Editor > upgrades_raw > Import data from CSV)
drop table if exists upgrades_raw;
create table upgrades_raw (
  id_upgrade     text primary key,
  stage          text not null check (stage in ('signed_up','accounts_connected','trial','quote')),
  plan           text,                 -- offre visée : lite, plus, pro, one
  amount         numeric(10,2),        -- € par an (prix de l'offre) ; vide si inconnu
  close_date     date,                 -- date de passage payant attendue
  last_activity  date                  -- dernière action de l'utilisateur
);

-- 2. Probabilité de passer payant, par étape (= critère de sortie de l'étape)
--    signed_up           0,05  inscrit, moins de 3 comptes : 8 % finissent payants, encore moins en 3 semaines
--    accounts_connected  0,15  moment aha atteint (3 comptes), pas encore d'essai
--    trial               0,40  essai Plus en cours : médiane RevenueCat 2026 des essais = 37 à 42 %
--    quote               0,60  proposition Pro ou Finary One faite par un conseiller
--    Toutes ces probabilités sont des hypothèses à recaler sur l'historique 2026.

-- 3. Forecast BRUT : tout le pipeline qui doit signer d'ici le 31 décembre
select round(sum(amount * case stage
         when 'signed_up'          then 0.05
         when 'accounts_connected' then 0.15
         when 'trial'              then 0.40
         when 'quote'              then 0.60
         else 0 end), 2) as forecast_brut,
       round(sum(amount), 2) as pipeline_total,
       count(*) as passages
from upgrades_raw
where close_date <= date '2026-12-31';

-- 4. Forecast NETTOYÉ : on retire les drapeaux rouges du cours
--    date de passage déjà dépassée, 45 jours sans activité, montant vide
select round(sum(amount * case stage
         when 'signed_up'          then 0.05
         when 'accounts_connected' then 0.15
         when 'trial'              then 0.40
         when 'quote'              then 0.60
         else 0 end), 2) as forecast_nettoye,
       count(*) as passages
from upgrades_raw
where close_date <= date '2026-12-31'
  and close_date >= date '2026-12-08'
  and last_activity >= date '2026-12-08' - 45
  and amount is not null;

-- 5. Ce qu'on a retiré, et pourquoi
select id_upgrade, stage, plan, amount, close_date, last_activity,
       case when close_date < date '2026-12-08' then 'date de passage dépassée'
            when last_activity < date '2026-12-08' - 45 then '45 jours sans activité'
            when amount is null then 'pas de montant'
       end as raison_retrait
from upgrades_raw
where close_date <= date '2026-12-31'
  and (close_date < date '2026-12-08'
       or last_activity < date '2026-12-08' - 45
       or amount is null)
order by id_upgrade;

-- 6. La baleine : un seul passage pèse-t-il plus d'un tiers du pipeline ?
select id_upgrade, plan, amount,
       round(100.0 * amount / sum(amount) over (), 1) as part_du_pipeline_pct
from upgrades_raw
where close_date <= date '2026-12-31' and amount is not null
order by amount desc
limit 3;
