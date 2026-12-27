-- Aissatou Diallo / Capital Advisory
-- Valeur des titres | valeur des titres
-- Régler les hypothèses dans la première ligne de paramètres.
WITH RECURSIVE param(taux,g,dette,hausse) AS (VALUES(0.10,0.02,5500000,0.045)),
base AS (SELECT SUM(CA) AS ventes,SUM(EBITDA) AS marge FROM V_Metier WHERE Annee='2025'),
flux(annee,actualise) AS (
 SELECT 1, ((marge-0.03*ventes)*0.75-0.01*ventes-ventes*0.12*(1-1/(1+hausse)))
            *(1+hausse)/(1+taux) FROM base,param WHERE taux>g
 UNION ALL
 SELECT annee+1,actualise*(1+hausse)/(1+taux) FROM flux,param WHERE annee<5
)
SELECT SUM(actualise)+MAX(CASE WHEN annee=5 THEN actualise END)*(1+g)/(taux-g)-dette AS Resultat,
       SUM(actualise) AS FluxActualises FROM flux,param GROUP BY g,taux,dette;
