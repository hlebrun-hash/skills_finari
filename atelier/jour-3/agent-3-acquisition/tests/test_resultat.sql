-- Teste la vue agent3_resultat (le verdict affiché dans le front) sur 4 scénarios fictifs.
-- Tout se passe dans une transaction annulée à la fin : aucune donnée réelle n'est modifiée.
-- À lancer après schema.sql (jour 2) puis acquisition.sql. Chaque ligne doit afficher ok = true.
begin;
truncate utilisateur, lead cascade;

-- Fabrique n utilisateurs inscrits il y a 10 jours, dont p payants, dans un groupe donné.
create function pg_temp.creer(groupe text, n int, p int, canal text default 'linkedin_ads') returns void language plpgsql as $$
declare i int; uid uuid; lid uuid;
begin
  for i in 1..n loop
    uid := gen_random_uuid();
    insert into utilisateur (id_utilisateur, email, date_inscription, plan_actuel)
    values (uid, groupe || i || '-' || uid || '@example.com', current_date - 10,
            case when i <= p then 'plus' else 'gratuit' end);
    if groupe in ('agent','temoin') then
      lid := gen_random_uuid();
      insert into lead (id_lead, email, source, opt_in_marketing, id_utilisateur)
      values (lid, 'lead-' || uid || '@example.com', 'linkedin_leadgen', true, uid);
      insert into lead_acquisition (id_lead, campagne, canal_agent, pays, texte_consentement, date_consentement, groupe_temoin, score_acquisition)
      values (lid, 'test', canal, 'FR', 'oui', now() - interval '30 days', groupe = 'temoin', 75);
    end if;
  end loop;
end $$;

-- Scénario A : 10 utilisateurs venus de l'agent seulement → trop tôt
select pg_temp.creer('agent', 10, 5), pg_temp.creer('autres', 100, 8);
select 'A. 10 utilisateurs agent' as scenario, verdict, verdict = 'Trop tôt' as ok from agent3_resultat;

-- Scénario B : 40 agent dont 12 payants (30 %), 100 autres dont 8 (8 %) → marche
truncate utilisateur, lead cascade;
select pg_temp.creer('agent', 40, 12), pg_temp.creer('autres', 100, 8), pg_temp.creer('temoin', 10, 1);
select 'B. agent 30 % contre 8 %' as scenario, verdict, verdict = 'L''agent marche' and ecart_points = 22.0
       and nouveaux_payants_agent = 12 and taux_temoin_pct = 10.0 as ok from agent3_resultat;

-- Scénario C : 40 agent dont 4 (10 %), 100 autres dont 8 (8 %) → pas de différence
truncate utilisateur, lead cascade;
select pg_temp.creer('agent', 40, 4), pg_temp.creer('autres', 100, 8);
select 'C. agent 10 % contre 8 %' as scenario, verdict, verdict = 'Pas de différence' as ok from agent3_resultat;

-- Scénario D : 40 agent dont 2 (5 %), 100 autres dont 8 (8 %) → ne marche pas
truncate utilisateur, lead cascade;
select pg_temp.creer('agent', 40, 2), pg_temp.creer('autres', 100, 8);
select 'D. agent 5 % contre 8 %' as scenario, verdict, verdict = 'L''agent ne marche pas' as ok from agent3_resultat;

-- La vue mensuelle sépare bien les groupes
select 'Mensuel : 2 groupes, bons totaux' as scenario,
       string_agg(groupe || '=' || nouveaux || '/' || payants, ' ' order by groupe) as detail,
       string_agg(groupe || '=' || nouveaux || '/' || payants, ' ' order by groupe) = 'agent=40/2 autres=100/8' as ok
from agent3_resultat_mensuel;

-- Par canal : 30 LinkedIn (9 payants), 20 commentaires YouTube (2 payants), 100 autres (8 payants)
truncate utilisateur, lead cascade;
select pg_temp.creer('agent', 30, 9), pg_temp.creer('agent', 20, 2, 'commentaire_youtube'), pg_temp.creer('autres', 100, 8);
select 'Par canal' as scenario,
       string_agg(canal_agent || ' ' || taux_pct || ' % (' || ecart_points || ' pts)', ' | ' order by canal_agent) as detail,
       string_agg(canal_agent || ' ' || taux_pct || ' % (' || ecart_points || ' pts)', ' | ' order by canal_agent)
         = 'commentaire_youtube 10.0 % (2.0 pts) | linkedin_ads 30.0 % (22.0 pts)' as ok
from agent3_resultat_par_canal;
select 'Global avec 2 canaux' as scenario, verdict, verdict = 'L''agent marche' and nouveaux_agent = 50 as ok from agent3_resultat;

-- Ce que le front affichera
select * from agent3_resultat;
rollback;
