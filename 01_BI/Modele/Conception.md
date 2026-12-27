# Justification du modèle

Aissatou Diallo / Capital Advisory

Chaque ligne d’Operations représente une observation métier. Revue contient les probabilités de test par méthode, identifiant et objectif. Garder ces deux faits séparés évite de multiplier les montants lors de la comparaison des méthodes.

Calendrier filtre les deux tables par une date de rattachement au premier jour du mois. La hiérarchie couvre l’exercice, le trimestre et le mois. Entite correspond à l’axe « Marché », Categorie à l’axe « Gamme ». Les clés sont contrôlées à l’import. Les six relations sont actives, de un à plusieurs et unidirectionnelles. Les observations disposent d’une seule date mensuelle, sans seconde date de gestion à modéliser.

Les deux tables Levier et Hypothese restent sans lien. Leur valeur sélectionnée modifie le calcul, sans éliminer les lignes historiques. Les ratios sont recalculés après filtrage. Si le dénominateur vaut zéro, DIVIDE laisse la mesure vide. Les mesures de comparaison exigent une seule année et un historique disponible.

L’échantillon de test de Revue couvre uniquement 2025. L’objectif principal est « Retard de paiement supérieur à 45 jours après échéance ». Les évaluations sont calculées séparément par méthode et par cible. La sélection annuelle est recalculée après filtres sur la base des probabilités, avec départage par identifiant. La revue mensuelle utilise 22 places par mois au maximum. L’échantillon du rapport a vocation à la démonstration, sans automatisation de décision individuelle.

Croissance à cinq ans de 4,5 %. La dette nette de 5,5 M€ est déduite uniquement sur le périmètre complet. Les segments affichent la valeur d’entreprise.

Le modèle lit dans les partitions Import des copies compressées des extractions. Les fichiers CSV voisins permettent un contrôle indépendant. Si une nouvelle source doit être substituée, remplacer la copie dans une version du modèle, actualiser les références de volume et de période puis rejouer les tests. Aucune connexion externe n’est requise pour relire la base intégrée.
