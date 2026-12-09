-- Vérifie la partie base de données de l'agent 3 sur les cas de test.
-- À lancer après schema.sql (jour 2) puis acquisition.sql. Chaque ligne doit afficher ok = true.
insert into lead (id_lead, email, source, opt_in_marketing, id_utilisateur) values
 ('a0000000-0000-0000-0000-000000000002','c2@example.com','linkedin_leadgen', false, null),
 ('a0000000-0000-0000-0000-000000000006','c6@example.com','partenaire_webinar', true, null),
 ('a0000000-0000-0000-0000-000000000007','c7@example.com','linkedin_leadgen', true, null),
 ('a0000000-0000-0000-0000-000000000009','c9@example.com','linkedin_leadgen', true, '11111111-0000-0000-0000-000000000001'),
 ('a0000000-0000-0000-0000-000000000013','c13@example.com','linkedin_leadgen', true, null);
insert into lead_acquisition (id_lead, campagne, pays, texte_consentement, date_consentement, opposition, demande_effacement, seniorite, profession_liberale, patrimoine_declare, interet_declare, effectif_entreprise, score_acquisition) values
 ('a0000000-0000-0000-0000-000000000002','test','FR','—', now()-interval '1 day', false, false,'cxo', true,'plus_500k','investir',50, null),
 ('a0000000-0000-0000-0000-000000000006','test','FR','oui', now()-interval '1200 days', false, false,'cxo', false,'plus_500k','investir',50, null),
 ('a0000000-0000-0000-0000-000000000007','test','FR','oui', now()-interval '30 days', true, true,'directeur', true,'plus_500k','investir',50, null),
 ('a0000000-0000-0000-0000-000000000009','test','FR','oui', now()-interval '5 days', false, false,'cxo', false,'plus_500k','investir',50, null),
 ('a0000000-0000-0000-0000-000000000013','test','FR','oui', now()-interval '1094 days', false, false,'directeur', false,'50k_500k','investir',50, null);

select 'score des cas (grille)' as test, calcul_score_acquisition(seniorite, profession_liberale, patrimoine_declare, interet_declare, effectif_entreprise) as obtenu
     , score_acquisition as enregistre,
       score_acquisition is null or score_acquisition = calcul_score_acquisition(seniorite, profession_liberale, patrimoine_declare, interet_declare, effectif_entreprise) as ok
from lead_acquisition order by right(id_lead::text, 2);

select 'qui est contactable' as test,
       string_agg(right(id_lead::text, 2), ',' order by right(id_lead::text, 2)) as contactables,
       string_agg(right(id_lead::text, 2), ',' order by right(id_lead::text, 2)) = '01,13' as ok
from leads_acquisition_contactables;
-- attendu : 01 (exemple CXO) et 13 (accord < 3 ans) ; exclus : 02 pas d'accord, 06 accord trop vieux,
-- 07 opposition + effacement, 09 déjà utilisateur (doublon → agent 2)

select 'CXO + 500k + intérêt + entreprise' as test, calcul_score_acquisition('cxo',false,'plus_500k','investir',50) as obtenu,
       calcul_score_acquisition('cxo',false,'plus_500k','investir',50) = 75 as ok
union all
select 'associé libéral (max)', calcul_score_acquisition('associe',true,'plus_500k','investir',50),
       calcul_score_acquisition('associe',true,'plus_500k','investir',50) = 100
union all
select 'rien de déclaré = 0, pas de malus', calcul_score_acquisition(null,false,null,null,null),
       calcul_score_acquisition(null,false,null,null,null) = 0;

-- Commentaires : le score se calcule tout seul à partir des signaux, et aucune colonne pour le pseudo ou le texte
insert into commentaire_social (id_commentaire, plateforme, id_contenu, date_commentaire, langue, signal_dirigeant, signal_patrimoine, signal_intention, compte_pro) values
 ('K21','instagram','post-1', now(), 'fr', true, true, true, true),
 ('K20','youtube','video-1', now(), 'fr', true, false, true, false),
 ('K27','youtube','video-1', now(), 'fr', false, true, false, false);
select 'score commentaire ' || id_commentaire as test, score_commentaire as obtenu,
       score_commentaire = case id_commentaire when 'K21' then 100 when 'K20' then 60 else 30 end as ok
from commentaire_social order by id_commentaire;
select 'aucune colonne pseudo ou texte' as test,
       count(*) as colonnes_interdites, count(*) = 0 as ok
from information_schema.columns
where table_name = 'commentaire_social' and column_name in ('pseudo','texte','auteur','nom','email');

-- Entrée de Dust : anonymisée, et les entreprises exclues n'y sont pas
insert into entreprise_cible (numero_entreprise, pays, denomination, secteur, effectif, source, categorie, opposition_prospection) values
 ('T-PME','FR','Test PME','avocats',30,'test','PME',false),
 ('T-OPP','FR','Test opposée','avocats',30,'test','PME',true),
 ('T-ETI','FR','Test filiale','avocats',30,'test','ETI',false);
select 'agent3_a_traiter : entreprises' as test,
       string_agg(id, ',' order by id) as obtenu,
       string_agg(id, ',' order by id) = '000000001,T-PME' as ok
from agent3_a_traiter where type = 'entreprise';
select 'agent3_a_traiter : aucune donnée personnelle' as test,
       count(*) filter (where entree::text ~* '(email|prenom|example\.com|denomination|pseudo|texte)') as lignes_fautives,
       count(*) filter (where entree::text ~* '(email|prenom|example\.com|denomination|pseudo|texte)') = 0 as ok
from agent3_a_traiter;
select 'agent3_a_traiter : 3 types' as test, string_agg(distinct type, ',') as obtenu,
       string_agg(distinct type, ',') = 'commentaire,entreprise,personne' as ok from agent3_a_traiter;
