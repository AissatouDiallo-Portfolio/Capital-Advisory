-- Aissatou Diallo / Capital Advisory
-- SQLite. Valeurs de test en première ligne, NULL autorise tous les groupes ou toutes les familles.
-- A = CMPC (%). B = Croissance (%). Entrer les taux en points de pourcentage.
-- Croissance à cinq ans de 4,5 %. La dette nette de 5,5 M€ est déduite uniquement sur le périmètre complet. Les segments affichent la valeur d’entreprise.
WITH RECURSIVE
param(exercice,groupe_vise,famille_visee,a,b) AS (VALUES(2025,NULL,NULL,10,2)),
base AS (
 SELECT * FROM Mensuel JOIN param ON SUBSTR(Mois,1,4)=CAST(exercice AS TEXT)
 WHERE (groupe_vise IS NULL OR Groupe=groupe_vise) AND (famille_visee IS NULL OR Famille=famille_visee)
 AND a BETWEEN 6 AND 16 AND b BETWEEN 0 AND 4
),
agrege AS (
 SELECT SUM(CA) AS Ventes,SUM(EBITDA) AS Marge, SUM(Nombre) AS Nb,MAX(a)/100.0 AS k,MAX(b)/100.0 AS g
 FROM base HAVING COUNT(DISTINCT Mois)=12
), flux(n,actualise,k,g,nb) AS (
 SELECT 1,((marge-.03*ventes)*.75-.01*ventes-ventes*.12*(1-1/1.045))*1.045/(1+k),k,g,nb
 FROM agrege WHERE k>g
 UNION ALL
 SELECT n+1,actualise*1.045/(1+k),k,g,nb FROM flux WHERE n<5
), valeur AS (
 SELECT SUM(actualise)+MAX(CASE WHEN n=5 THEN actualise END)*(1+MAX(g))/(MAX(k)-MAX(g)) AS VE, MAX(nb) AS Nb FROM flux
)
SELECT VE AS Resultat, CASE WHEN Nb=2592 THEN VE-5500000 END AS Titres FROM valeur;
