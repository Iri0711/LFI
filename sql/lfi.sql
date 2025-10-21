-- Création de la base de données
CREATE DATABASE IF NOT EXISTS budget_citoyens_2025;
USE budget_citoyens_2025;

-- Table des années budgétaires
CREATE TABLE annees_budgetaires (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee INT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



-- Table des secteurs économiques
CREATE TABLE secteurs_economiques (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    description TEXT
);



-- Table des sous-secteurs
CREATE TABLE sous_secteurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    secteur_id INT,
    nom VARCHAR(150) NOT NULL,
    FOREIGN KEY (secteur_id) REFERENCES secteurs_economiques(id)
);



-- Table de la croissance sectorielle
CREATE TABLE croissance_sectorielle (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    sous_secteur_id INT,
    taux_croissance DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id),
    FOREIGN KEY (sous_secteur_id) REFERENCES sous_secteurs(id)
);



-- Table des indicateurs macroéconomiques
CREATE TABLE indicateurs_macroeconomiques (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    pib_nominal DECIMAL(15,1),
    taux_croissance DECIMAL(4,2),
    inflation DECIMAL(4,2),
    ratio_depenses_publiques DECIMAL(4,2),
    solde_global DECIMAL(4,2),
    solde_primaire DECIMAL(10,1),
    taux_change_usd DECIMAL(8,2),
    taux_change_eur DECIMAL(8,2),
    taux_investissement_public DECIMAL(4,2),
    taux_investissement_prive DECIMAL(4,2),
    taux_pression_fiscale DECIMAL(4,2),
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id)
);



-- Table des catégories de recettes
CREATE TABLE categories_recettes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    description TEXT
);



-- Table des types d'impôts
CREATE TABLE types_impots (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categorie_recette_id INT,
    code VARCHAR(20) UNIQUE NOT NULL,
    nom VARCHAR(150) NOT NULL,
    FOREIGN KEY (categorie_recette_id) REFERENCES categories_recettes(id)
);



-- Table des recettes détaillées
CREATE TABLE recettes_detaillees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    type_impot_id INT,
    montant DECIMAL(15,1) NOT NULL,
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id),
    FOREIGN KEY (type_impot_id) REFERENCES types_impots(id)
);

-- Insertion des recettes fiscales intérieures 2024


-- Table des types de dépenses
CREATE TABLE types_depenses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    categorie ENUM('COURANTE', 'INVESTISSEMENT', 'DETTE') NOT NULL
);



-- Table des dépenses détaillées
CREATE TABLE depenses_detaillees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    type_depense_id INT,
    montant DECIMAL(15,1) NOT NULL,
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id),
    FOREIGN KEY (type_depense_id) REFERENCES types_depenses(id)
);

-- Insertion des dépenses 2024


-- Table des ministères et institutions
CREATE TABLE ministeres (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    nom VARCHAR(200) NOT NULL,
    type ENUM('INSTITUTION', 'MINISTERE', 'ORGANE') NOT NULL
);



-- Table des budgets par ministère
CREATE TABLE budgets_ministeres (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    ministere_id INT,
    montant DECIMAL(15,1) NOT NULL,
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id),
    FOREIGN KEY (ministere_id) REFERENCES ministeres(id)
);

-- Insertion des budgets 2024


-- Table de la dette
CREATE TABLE dette_publique (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    type_dette ENUM('INTERIEURE', 'EXTERIEURE') NOT NULL,
    principal DECIMAL(15,1),
    interets DECIMAL(15,1),
    taux_interet_moyen DECIMAL(5,2),
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id)
);



-- Table des postes budgétaires autorisés
CREATE TABLE postes_budgetaires (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    ministere_id INT,
    postes_autorises INT NOT NULL,
    FOREIGN KEY (ministere_id) REFERENCES ministeres(id),
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id)
);



-- Table du déficit budgétaire
CREATE TABLE deficit_budgetaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    annee_id INT,
    recettes_total DECIMAL(15,1),
    depenses_total DECIMAL(15,1),
    deficit DECIMAL(15,1),
    deficit_pib DECIMAL(4,2),
    financement_interieur DECIMAL(15,1),
    financement_exterieur DECIMAL(15,1),
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id)
);


-- Table des programmes d'investissement
-- Supprimer la table programmes_investissement existante
DROP TABLE IF EXISTS programmes_investissement;

-- Créer une table pour les catégories de programmes d'investissement
CREATE TABLE categories_programmes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sous_secteur_id INT,
    nom_categorie VARCHAR(150) NOT NULL,
    FOREIGN KEY (sous_secteur_id) REFERENCES sous_secteurs(id)
);

-- Insérer les catégories de programmes liées aux sous-secteurs

-- Table des programmes d'investissement avec clé étrangère vers categories_programmes
CREATE TABLE programmes_investissement (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categorie_programme_id INT,
    description TEXT NOT NULL,
    details TEXT,
    annee_id INT,
    montant_estime DECIMAL(15,1),
    source_financement ENUM('INTERNE', 'EXTERNE', 'MIXTE'),
    FOREIGN KEY (categorie_programme_id) REFERENCES categories_programmes(id),
    FOREIGN KEY (annee_id) REFERENCES annees_budgetaires(id)
);

-- Insertion des programmes d'investissement avec les relations correctes



-- Table des dispositions fiscales
CREATE TABLE dispositions_fiscales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type_impot VARCHAR(100) NOT NULL,
    disposition TEXT NOT NULL,
    article VARCHAR(50) NOT NULL,
    entree_vigueur DATE
);


-- Table des acronymes
CREATE TABLE acronymes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    acronymes VARCHAR(20) UNIQUE NOT NULL,
    signification TEXT NOT NULL
);



-- Table du glossaire
CREATE TABLE glossaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    terme VARCHAR(100) UNIQUE NOT NULL,
    definition TEXT NOT NULL
);



-- Création des index pour optimiser les performances
CREATE INDEX idx_recettes_annee ON recettes_detaillees(annee_id);
CREATE INDEX idx_recettes_type ON recettes_detaillees(type_impot_id);
CREATE INDEX idx_depenses_annee ON depenses_detaillees(annee_id);
CREATE INDEX idx_depenses_type ON depenses_detaillees(type_depense_id);
CREATE INDEX idx_budgets_annee ON budgets_ministeres(annee_id);
CREATE INDEX idx_budgets_ministere ON budgets_ministeres(ministere_id);
CREATE INDEX idx_croissance_annee ON croissance_sectorielle(annee_id);
CREATE INDEX idx_croissance_secteur ON croissance_sectorielle(sous_secteur_id);

-- Vue pour faciliter l'accès aux données des programmes d'investissement


-- Index pour optimiser les performances
CREATE INDEX idx_programmes_categorie ON programmes_investissement(categorie_programme_id);
CREATE INDEX idx_programmes_annee ON programmes_investissement(annee_id);
CREATE INDEX idx_categories_sous_secteur ON categories_programmes(sous_secteur_id);


