<p><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/"><img src="visuels/projets.png" width="129" alt="Mes projets"></a> &nbsp; <a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#CA/video"><img src="visuels/lecture.png" width="154" alt="Vidéo Power BI"></a> <a href="09_Note/Synthese.pdf"><img src="visuels/fiche.png" width="147" alt="Synthèse PDF"></a> <a href="#fichiers-et-code"><img src="visuels/sources.png" width="162" alt="Fichiers et code"></a></p>

<img src="visuels/entete.jpg" width="100%" alt="Capital Advisory · Quelle valeur donner aux titres d’un fabricant d’optiques ?">

<table><tr><td width="43%"><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#CA/video"><img src="visuels/demo.jpg" width="100%" alt="Voir la vidéo Power BI · Capital Advisory"></a></td><td valign="middle"><strong>Avec les mêmes prévisions de ventes, la valeur des titres passe de 49,47 M€ à 27,26 M€ lorsque le taux d’actualisation passe de 8 % à 12 %.</strong><br><br>Avant de proposer un prix, je vérifierais les créances en retard et les encaissements. J’isolerais également les investissements nécessaires au maintien de la production.</td></tr></table>

| Ventes 2025 | Marge EBITDA | Valeur centrale des titres |
| :--- | :--- | :--- |
| **27,29 M€** | **19,2 %** | **35,58 M€** |

Aissatou Diallo · Données simulées · [Télécharger la vidéo MP4](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/14_Videos/CA_PowerBI_Aissatou_Diallo.mp4) · [Rapport détaillé](08_Analyse/Analyse.pdf)

## Ma démarche

Je pars des ventes et de l’EBITDA de 2025 pour projeter les flux de trésorerie disponibles sur cinq ans. J’actualise ces flux et la valeur terminale, puis je retire 5,5 M€ de dette nette pour obtenir la valeur des titres.

**Point de vigilance**

La croissance à long terme et le coût du capital pèsent fortement sur la valeur terminale. La fourchette dépend des hypothèses retenues.

## Fichiers et code

<a href="https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/archive/refs/heads/main.zip"><img src="visuels/zip.png" width="152" alt="Télécharger le projet complet en ZIP"></a>

Pour consulter les résultats sans logiciel supplémentaire, ouvrez la synthèse ou la vidéo. Pour explorer les mesures dans Power BI Desktop, décompressez le ZIP Power BI dans un dossier court et ouvrez **Aissatou_Diallo_CA.pbip** en conservant les dossiers associés. La vidéo illustre le fonctionnement attendu du rapport. Les contrôles locaux sont détaillés dans la [fiche de validation](17_Tests/Validation.pdf).

| Ressource | Contenu | Accès |
| --- | --- | --- |
| Synthèse | Décision proposée et principaux chiffres | [PDF](09_Note/Synthese.pdf) |
| Analyse détaillée | Hypothèses, résultats et limites | [PDF](08_Analyse/Analyse.pdf) |
| Power BI | Projet PBIP, modèle et fichiers associés | [ZIP](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/01_BI/CA_BI_Aissatou_Diallo.zip) |
| Guide Power BI | Ouverture du rapport et navigation | [PDF](01_BI/Guide/Guide.pdf) |
| Excel | Classeur de pilotage | [XLSX](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/03_Excel/Pilotage.xlsx) |
| Données Excel | Classeur source | [XLSX](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/03_Excel/Sources.xlsx) |
| SQL | Scenario.sql | [SQL](04_SQL/Scenario.sql) |
| Base SQLite | Données et vues à interroger | [SQLite](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/07_Data/Etude.sqlite) |
| Mesures DAX | Définition et calcul des indicateurs | [DAX](01_BI/DAX/Catalogue.dax) |
| Python | Préparation et analyse | [PY](05_Python/Analyse.py) |
| Notebook | Étapes de calcul et interprétation | [IPYNB](05_Python/Etude.ipynb) |
| Modélisation | Comparaison de modèles et réseau de neurones | [PY](06_DL/Reseau.py) |
| Données | Dictionnaire.csv | [CSV](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/07_Data/Dictionnaire.csv) |
| Présentation | Support de restitution | [PPTX](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/10_Slides/Comite.pptx) |
| Contrôles | Vérifications effectuées et limites | [PDF](17_Tests/Validation.pdf) |
| Vidéo | Aperçu simulé du rapport Power BI | [MP4](https://github.com/AissatouDiallo-Portfolio/Capital-Advisory/raw/refs/heads/main/14_Videos/CA_PowerBI_Aissatou_Diallo.mp4) |

## Vérifier le résultat

Dans Etude.sqlite, Scenario.sql donne 35,58 M€ avec un taux de 10 % et une croissance terminale de 2 %. En ramenant le taux à 8 % sans toucher aux autres paramètres, on retrouve 49,47 M€.

[Requêtes SQL](04_SQL) · [Scripts Python](05_Python) · [Données](07_Data) · [Documentation Power BI](01_BI) · [Tests](17_Tests)

---

© Aissatou Diallo · [Conditions de réutilisation](NOTICE.md) · [Mes projets](https://aissatoudiallo-portfolio.github.io/Horizon-Group/)
