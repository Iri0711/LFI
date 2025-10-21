INSERT INTO annees_budgetaires (annee) VALUES 
(2024), (2025), (2026);

INSERT INTO secteurs_economiques (code, nom, description) VALUES
('PRIM', 'Secteur Primaire', 'Agriculture, élevage, pêche, sylviculture'),
('SEC', 'Secteur Secondaire', 'Industries extractives et manufacturières'),
('TER', 'Secteur Tertiaire', 'Services, commerce, tourisme, administration');

INSERT INTO sous_secteurs (secteur_id, nom) VALUES
(1, 'Agriculture'),
(1, 'Élevage et pêche'),
(1, 'Sylviculture'),
(2, 'Industrie extractive'),
(2, 'Alimentaire, boisson, tabac'),
(2, 'Textile'),
(2, 'Bois, papiers, imprimerie'),
(2, 'Matériaux de construction'),
(2, 'Industrie métallique'),
(2, 'Machine, matériels électriques'),
(2, 'Industries diverses'),
(2, 'Électricité, eau, gaz'),
(3, 'BTP'),
(3, 'Commerce, entretiens, réparations'),
(3, 'Hôtel, restaurant'),
(3, 'Transport'),
(3, 'Poste et télécommunication'),
(3, 'Banque, assurance'),
(3, 'Services aux entreprises'),
(3, 'Administration'),
(3, 'Éducation'),
(3, 'Santé'),
(3, 'Services rendus aux ménages');

INSERT INTO croissance_sectorielle (annee_id, sous_secteur_id, taux_croissance) VALUES
(1, 1, 6.0), (2, 1, 9.5),
(1, 2, 3.9), (2, 2, 4.0),
(1, 3, 1.0), (2, 3, 1.1),
(1, 4, -20.8), (2, 4, 4.0),
(1, 5, 0.9), (2, 5, 2.4),
(1, 6, 31.6), (2, 6, 4.0),
(1, 7, 0.4), (2, 7, 0.7),
(1, 8, 7.9), (2, 8, 8.0),
(1, 9, 7.2), (2, 9, 7.3),
(1, 10, 3.1), (2, 10, 3.2),
(1, 11, 0.5), (2, 11, 0.6),
(1, 12, 3.9), (2, 12, 4.0),
(1, 13, 3.2), (2, 13, 3.6),
(1, 14, 4.2), (2, 14, 4.3),
(1, 15, 14.7), (2, 15, 14.9),
(1, 16, 7.0), (2, 16, 7.2),
(1, 17, 13.4), (2, 17, 13.7),
(1, 18, 5.3), (2, 18, 6.1),
(1, 19, 2.3), (2, 19, 2.4),
(1, 20, 1.7), (2, 20, 1.9),
(1, 21, 1.7), (2, 21, 1.8),
(1, 22, 1.8), (2, 22, 1.9),
(1, 23, 1.3), (2, 23, 1.4);


INSERT INTO indicateurs_macroeconomiques (annee_id, pib_nominal, taux_croissance, inflation, ratio_depenses_publiques, solde_global, solde_primaire, taux_change_usd, taux_change_eur, taux_investissement_public, taux_investissement_prive, taux_pression_fiscale) VALUES
(1, 78945.4, 4.4, 8.2, 16.2, -4.3, 214.2, 4508.6, 4905.5, 6.1, 14.6, 10.6),
(2, 88851.6, 5.0, 7.1, 18.4, -4.1, 1097.6, 4688.8, 5275.2, 9.6, 12.0, 11.2),
(3, 99826.3, 5.2, 7.2, 17.8, -4.1, 866.0, 4853.2, 5532.7, 8.3, 13.7, 11.8);


INSERT INTO categories_recettes (code, nom, description) VALUES
('FISC_INT', 'Recettes fiscales intérieures', 'Impôts perçus à l''intérieur du pays'),
('DOUANES', 'Recettes douanières', 'Droits et taxes perçus aux frontières'),
('NON_FISC', 'Recettes non fiscales', 'Revenus non fiscaux de l''État'),
('DONS', 'Dons', 'Aides et dons internationaux');


INSERT INTO types_impots (categorie_recette_id, code, nom) VALUES
(1, 'IR', 'Impôt sur les revenus'),
(1, 'IRSA', 'Impôt sur les revenus Salariaux et Assimilés'),
(1, 'IRCM', 'Impôt sur les revenus des Capitaux Mobiliers'),
(1, 'IPVI', 'Impôt sur les plus-values Immobilières'),
(1, 'IS', 'Impôt Synthétique'),
(1, 'ENR', 'Droit d''Enregistrement'),
(1, 'TVA', 'Taxe sur la Valeur Ajoutée (y compris Taxe sur les transactions Mobiles)'),
(1, 'IMP', 'Impôt sur les marchés Publics'),
(1, 'ACCISE', 'Droit d''Accise (y compris Taxe environnementale)'),
(1, 'TAX_ASS', 'Taxes sur les Assurances'),
(1, 'TIMBRE', 'Droit de Timbres'),
(2, 'DD', 'Droit de douane'),
(2, 'TVA_IMP', 'TVA à l''importation'),
(2, 'TPP', 'Taxe sur les produits pétroliers'),
(2, 'TVA_PP', 'TVA sur les produits pétroliers'),
(2, 'NAV', 'Droit de navigation'),
(3, 'DIV', 'Dividendes'),
(3, 'PIF', 'Productions immobilières financières'),
(3, 'RED_PECHE', 'Redevance de pêche'),
(3, 'RED_MINE', 'Redevance minières'),
(3, 'RED_AUTRE', 'Autres redevance'),
(3, 'PROD_ACT', 'Produits des activités et autres');


INSERT INTO recettes_detaillees (annee_id, type_impot_id, montant) VALUES
(1, 1, 1179.0), (1, 2, 848.2), (1, 3, 78.2), (1, 4, 14.0),
(1, 5, 132.3), (1, 6, 49.0), (1, 7, 1400.2), (1, 8, 148.7),
(1, 9, 754.1), (1, 10, 17.2), (1, 11, 14.1);

-- Insertion des recettes fiscales intérieures 2025
INSERT INTO recettes_detaillees (annee_id, type_impot_id, montant) VALUES
(2, 1, 1411.4), (2, 2, 889.9), (2, 3, 93.7), (2, 4, 18.3),
(2, 5, 164.7), (2, 6, 62.8), (2, 7, 1742.2), (2, 8, 250.0),
(2, 9, 955.4), (2, 10, 20.6), (2, 11, 16.8);

-- Insertion des recettes douanières 2024
INSERT INTO recettes_detaillees (annee_id, type_impot_id, montant) VALUES
(1, 12, 847.5), (1, 13, 1768.3), (1, 14, 308.0),
(1, 15, 842.8), (1, 16, 1.2);

-- Insertion des recettes douanières 2025
INSERT INTO recettes_detaillees (annee_id, type_impot_id, montant) VALUES
(2, 12, 1010.7), (2, 13, 2148.3), (2, 14, 326.0),
(2, 15, 879.0), (2, 16, 1.9);

-- Insertion des recettes non fiscales 2024
INSERT INTO recettes_detaillees (annee_id, type_impot_id, montant) VALUES
(1, 17, 89.5), (1, 18, 0.5), (1, 19, 10.0),
(1, 20, 84.9), (1, 21, 9.7), (1, 22, 11.1);

-- Insertion des recettes non fiscales 2025
INSERT INTO recettes_detaillees (annee_id, type_impot_id, montant) VALUES
(2, 17, 120.2), (2, 18, 2.1), (2, 19, 15.0),
(2, 20, 331.2), (2, 21, 10.0), (2, 22, 8.1);


INSERT INTO types_depenses (code, nom, categorie) VALUES
('INT_DETTE', 'Intérêts de la dette', 'DETTE'),
('SOLDE', 'Dépenses courantes de solde', 'COURANTE'),
('HORS_SOLDE', 'Dépenses courantes hors solde', 'COURANTE'),
('INDEMNITES', 'Indemnités', 'COURANTE'),
('BIENS_SERV', 'Biens/Services', 'COURANTE'),
('TRANSFERT', 'Transferts et subventions', 'COURANTE'),
('INVEST', 'Dépenses d''investissement', 'INVESTISSEMENT'),
('PIP_INT', 'PIP sur financement interne', 'INVESTISSEMENT'),
('PIP_EXT', 'PIP sur financement externe', 'INVESTISSEMENT'),
('AUTRES_TRES', 'Autres opérations nettes du trésor', 'COURANTE');

INSERT INTO depenses_detaillees (annee_id, type_depense_id, montant) VALUES
(1, 1, 672.0), (1, 2, 3814.5), (1, 3, 3069.0),
(1, 4, 244.8), (1, 5, 573.2), (1, 6, 2251.0),
(1, 7, 4836.8), (1, 8, 1262.5), (1, 9, 3574.3),
(1, 10, 390.2);

-- Insertion des dépenses 2025
INSERT INTO depenses_detaillees (annee_id, type_depense_id, montant) VALUES
(2, 1, 756.5), (2, 2, 3846.4), (2, 3, 2304.3),
(2, 4, 244.8), (2, 5, 504.7), (2, 6, 1554.8),
(2, 7, 8537.2), (2, 8, 2377.3), (2, 9, 6159.9),
(2, 10, 860.6);


INSERT INTO ministeres (code, nom, type) VALUES
('PRES', 'Présidence de la République', 'INSTITUTION'),
('SENAT', 'Sénat', 'INSTITUTION'),
('AN', 'Assemblée Nationale', 'INSTITUTION'),
('HCC', 'Haute Cour Constitutionnelle', 'INSTITUTION'),
('PRIM', 'Primature', 'INSTITUTION'),
('CFM', 'Conseil du Famphavanana Malagasy', 'INSTITUTION'),
('CENI', 'Commission Électorale Nationale Indépendante', 'INSTITUTION'),
('DEFENSE', 'Ministère de la Défense Nationale', 'MINISTERE'),
('AFF_ETR', 'Ministère des Affaires Étrangères', 'MINISTERE'),
('JUSTICE', 'Ministère de la Justice', 'MINISTERE'),
('INTERIEUR', 'Ministère de l''Intérieur', 'MINISTERE'),
('ECOFIN', 'Ministère de l''Économie et des Finances', 'MINISTERE'),
('SECU_PUB', 'Ministère de la Sécurité Publique', 'MINISTERE'),
('IND_COM', 'Ministère de l''Industrialisation et du Commerce', 'MINISTERE'),
('DECENTRAL', 'Ministère de la Décentralisation et de l''Aménagement du Territoire', 'MINISTERE'),
('TRAVAIL', 'Ministère du Travail, de l''Emploi et de la Fonction Publique', 'MINISTERE'),
('TOURISM', 'Ministère du Tourisme et de l''Artisanat', 'MINISTERE'),
('ENS_SUP', 'Ministère de l''Enseignement Supérieur et de la Recherche Scientifique', 'MINISTERE'),
('ENVIRON', 'Ministère de l''Environnement et du Développement Durable', 'MINISTERE'),
('EDUC_NAT', 'Ministère de l''Éducation Nationale', 'MINISTERE'),
('TRANSPORT', 'Ministère des Transports et de la Météorologie', 'MINISTERE'),
('SANTE', 'Ministère de la Santé Publique', 'MINISTERE'),
('COMM_CULT', 'Ministère de la Communication et de la Culture', 'MINISTERE'),
('TRAV_PUB', 'Ministère des Travaux Publics', 'MINISTERE'),
('MINES', 'Ministère des Mines et des Ressources Stratégiques', 'MINISTERE'),
('ENERGIE', 'Ministère de l''Énergie et des Hydrocarbures', 'MINISTERE'),
('EAU', 'Ministère de l''Eau, de l''Assainissement et de l''Hygiène', 'MINISTERE'),
('AGRIC', 'Ministère de l''Agriculture et de l''Élevage', 'MINISTERE'),
('PECHE', 'Ministère de la Pêche et de l''Économie Bleue', 'MINISTERE'),
('ENS_TECH', 'Ministère de l''Enseignement Technique et de la Formation Professionnelle', 'MINISTERE'),
('ARTISAN', 'Ministère de l''Artisanat et des Métiers', 'MINISTERE'),
('NUMERIQUE', 'Ministère du Développement Numérique, des Postes et des Télécommunications', 'MINISTERE'),
('POPULATION', 'Ministère de la Population et des Solidarités', 'MINISTERE'),
('JEUNESSE', 'Ministère de la Jeunesse et des Sports', 'MINISTERE'),
('NOU_Villes', 'Secrétariat d''État en charge des Nouvelles Villes et de l''Habitat', 'MINISTERE'),
('GENDARM', 'Ministère délégué chargé de la Gendarmerie', 'MINISTERE'),
('SOUVR_ALIM', 'Secrétariat d''État en charge de la Souveraineté Alimentaire', 'MINISTERE'),
('HCDDED', 'Haut Conseil pour la Défense de la Démocratie et de l''État de Droit', 'ORGANE'),
('CNIDH', 'Commission Nationale Indépendante des Droits de l''Homme', 'ORGANE'),
('HCJ', 'Haute Cour de Justice', 'ORGANE');



INSERT INTO budgets_ministeres (annee_id, ministere_id, montant) VALUES
(1, 1, 177.1), (1, 2, 22.1), (1, 3, 87.4), (1, 4, 11.9),
(1, 5, 278.3), (1, 6, 6.7), (1, 7, 113.3), (1, 8, 557.0),
(1, 9, 99.2), (1, 10, 199.6), (1, 11, 150.2), (1, 12, 2848.0),
(1, 13, 228.3), (1, 14, 113.2), (1, 15, 356.8), (1, 16, 31.8),
(1, 17, 19.2), (1, 18, 284.2), (1, 19, 94.4), (1, 20, 1532.8),
(1, 21, 63.9), (1, 22, 716.6), (1, 23, 38.4), (1, 24, 1217.3),
(1, 25, 18.3), (1, 26, 407.9), (1, 27, 306.1), (1, 28, 469.8),
(1, 29, 29.9), (1, 30, 103.7), (1, 31, 2.5), (1, 32, 8.4),
(1, 33, 99.1), (1, 34, 40.5), (1, 35, 247.1), (1, 36, 414.8),
(1, 37, 0.0), (1, 38, 2.1), (1, 39, 2.1), (1, 40, 3.7);

-- Insertion des budgets 2025
INSERT INTO budgets_ministeres (annee_id, ministere_id, montant) VALUES
(2, 1, 224.7), (2, 2, 21.3), (2, 3, 85.9), (2, 4, 9.3),
(2, 5, 339.9), (2, 6, 6.3), (2, 7, 16.4), (2, 8, 543.2),
(2, 9, 104.7), (2, 10, 219.8), (2, 11, 134.7), (2, 12, 2332.7),
(2, 13, 229.2), (2, 14, 119.6), (2, 15, 568.1), (2, 16, 33.7),
(2, 17, 43.9), (2, 18, 285.6), (2, 19, 188.8), (2, 20, 1562.0),
(2, 21, 216.3), (2, 22, 921.0), (2, 23, 32.1), (2, 24, 2327.5),
(2, 25, 18.1), (2, 26, 1332.0), (2, 27, 600.2), (2, 28, 795.5),
(2, 29, 28.8), (2, 30, 94.8), (2, 31, 0.0), (2, 32, 8.8),
(2, 33, 193.4), (2, 34, 58.1), (2, 35, 138.8), (2, 36, 446.4),
(2, 37, 127.3), (2, 38, 2.0), (2, 39, 2.0), (2, 40, 3.5);


INSERT INTO dette_publique (annee_id, type_dette, principal, interets, taux_interet_moyen) VALUES
(2, 'EXTERIEURE', 880.9, 314.2, NULL),
(2, 'INTERIEURE', NULL, 442.2, 13.0);


INSERT INTO postes_budgetaires (annee_id,ministere_id, postes_autorises) VALUES
(2,8, 1000), (2,22, 300), (2,13, 1000), (2,20, 3000),
(2,30, 250), (2,18, 100), (2,36, 1000);


INSERT INTO deficit_budgetaire (annee_id, recettes_total, depenses_total, deficit, deficit_pib, financement_interieur, financement_exterieur) VALUES
(2, 12962.7, 16304.9, 3642.2, 4.1, 494.6, 3147.6);


INSERT INTO categories_programmes (sous_secteur_id, nom_categorie) VALUES
-- Énergie (lié au sous-secteur "Électricité, eau, gaz" - ID 12)
(12, 'Hydroélectricité'),
(12, 'Énergie solaire'),
(12, 'Transition écologique'),
(12, 'Infrastructures énergétiques'),
(12, 'Transformation des déchets en énergie'),

-- Agriculture (lié au sous-secteur "Agriculture" - ID 1)
(1, 'Production de riz'),
(1, 'Réhabilitation des infrastructures agricoles'),
(1, 'Mécanisation et modernisation'),
(1, 'Usines d''engrais'),
(1, 'Développement de l''aquaculture'),
(1, 'Infrastructures agricoles'),
(1, 'Transition vers des systèmes agricoles durables'),

-- Infrastructures (liés aux sous-secteurs BTP et Transport)
(13, 'Infrastructures routières'), -- BTP
(16, 'Projets de transport'), -- Transport
(13, 'Projets urbains'), -- BTP
(13, 'Aménagement urbain'), -- BTP
(13, 'Pipeline et infrastructures hydrauliques'), -- BTP

-- Santé (lié au sous-secteur "Santé" - ID 22)
(22, 'Infrastructures de santé'),
(22, 'Programmes de santé publique'),

-- Éducation (lié au sous-secteur "Éducation" - ID 21)
(21, 'Infrastructures éducatives'),
(21, 'Formation professionnelle'),
(21, 'Digitalisation');


INSERT INTO programmes_investissement (categorie_programme_id, description, details, annee_id, source_financement) VALUES
-- Programmes énergétiques
(1, 'Poursuite des projets hydroélectriques Mandraka III et Volobe', 'Augmentation de la production d''électricité nationale', 2, 'MIXTE'),
(2, 'Installation de 150 MW de centrales solaires', 'Extension des kits solaires 3 kW dans le cadre du projet Hazavana ho anao', 2, 'EXTERNE'),
(3, 'Promotion des technologies de cuisson écologiques', 'Éthanol, biogaz, charbon écologique via Smart Clean Cooking', 2, 'MIXTE'),
(4, 'Hybridation des sources d''énergie et développement de la production locale', 'Diversification du mix énergétique', 2, 'INTERNE'),
(5, 'Développement de projets de transformation des déchets en énergie', 'Génération de 20 à 30 MW à partir des déchets', 2, 'EXTERNE'),

-- Programmes agricoles
(6, 'Distribution de semences hybrides et mécanisation', 'Soutien aux projets Titre vert et Ankohonana miarina pour augmenter la production d''un million de tonnes de paddy', 2, 'MIXTE'),
(7, 'Modernisation des systèmes d''irrigation', 'Réhabilitation des barrages et périmètres irrigués', 2, 'INTERNE'),
(8, 'Mise en œuvre de techniques agricoles modernes PFUMVUDZA', 'Amélioration de la productivité agricole', 2, 'MIXTE'),
(9, 'Construction d''usines locales d''engrais', 'Réduction de la dépendance aux importations d''engrais', 2, 'EXTERNE'),
(10, 'Développement de l''aquaculture', 'Renforcement de la sécurité alimentaire à Madagascar', 2, 'MIXTE'),
(11, 'Construction de canaux d''irrigation, digues et systèmes de gestion de l''eau', 'Infrastructures de stockage des récoltes dans les zones agricoles', 2, 'INTERNE'),
(12, 'Accompagnement dans la modernisation des techniques agricoles', 'Promotion des pratiques agricoles durables', 2, 'MIXTE'),

-- Programmes d'infrastructures
(13, 'Poursuite des travaux sur la RN13 et l''autoroute Antananarivo-Toamasina', 'Amélioration de la connectivité et de la mobilité nationale', 2, 'EXTERNE'),
(14, 'Développement de solutions de transport urbain', 'Train urbain et lignes de transport par câble', 2, 'MIXTE'),
(15, 'Aménagement du flyover Anosizato et du Kianja Maki Andohatapenaka', 'Dynamisation des échanges commerciaux via les corridors économiques', 2, 'INTERNE'),
(16, 'Mise en œuvre du projet Lake Village d''Ivato', 'Développement urbain et amélioration des infrastructures locales', 2, 'MIXTE'),
(17, 'Construction du pipeline Efaho', 'Approvisionnement en eau dans le sud du pays', 2, 'EXTERNE'),

-- Programmes sociaux
(18, 'Opérationnalisation de centres de santé', 'Distribution de vaccins et programmes de santé publique contre les maladies transmissibles', 2, 'MIXTE'),
(19, 'Programmes de santé publique', 'Lutte contre les maladies transmissibles et distribution de vaccins', 2, 'EXTERNE'),
(20, 'Construction d''écoles et distribution de kits scolaires', 'Mise en place de cantines scolaires', 2, 'INTERNE'),
(21, 'Mise en place des centres de formation de masse', 'Renforcement des compétences professionnelles', 2, 'MIXTE'),
(22, 'Distribution des karinem-pokontany avec QR code', 'Amélioration de la traçabilité des aides sociales', 2, 'INTERNE');


INSERT INTO dispositions_fiscales (type_impot, disposition, article) VALUES
('Impôt sur les revenus (IR)', 'Minima de perception pour les compagnies pétrolières : 1 000 000 Ar, majoré de 7% du chiffre d''affaires annuel HT', 'Art. 01.01.14 a'),
('Impôt sur les revenus (IR)', 'Minima de perception pour les détaillants de carburant : 1% du chiffre d''affaires HT', 'Art. 01.01.14 b'),
('Impôt sur les marchés publics (IMP)', 'Exonération des revenus des marchés financés par des fonds RSE et des transactions avec la Banky Foiben''i Madagaskara', 'Art. 01.01.46'),
('Impôt synthétique (IS)', 'Modifications des délais de déclaration fiscale : Déclarations à soumettre "au plus tard le 15 du mois suivant"', 'Art. 01.02.07 bis'),
('Impôt sur les revenus salariaux et assimilés (IRSA)', 'Limitation à 2% du salaire brut pour la déduction des cotisations de santé', 'Art. 01.03.09'),
('Impôt sur les revenus salariaux et assimilés (IRSA)', 'Réduction d''impôt de 2 000 Ar pour les personnes à charge', 'Art. 01.03.19'),
('Taxe sur les transactions mobiles', 'Taux de la taxe fixé à 0,5%, appliqué sur le montant transféré ou reçu', 'Art. 03.02.18'),
('TVA', 'TVA à 10 % : Applicable aux importations et ventes de gaz butane', 'Art. 06.01.12');


INSERT INTO acronymes (acronymes, signification) VALUES
('BAD', 'Banque Africaine pour le Développement'),
('CRCM', 'Caisse de Retraite Civile et Militaire'),
('HT', 'Hors Taxe'),
('IFPB', 'Impôt Foncier sur la Propriété Bâtie'),
('IFT', 'Impôt Foncier sur le Terrain'),
('IMP', 'Impôt sur les Marchés Publics'),
('IR', 'Impôt sur les Revenus'),
('IRCM', 'Impôt Sur les Revenus des Capitaux Mobiliers'),
('KW', 'Kilowatt'),
('LF', 'Loi de Finances'),
('LFI', 'Loi de Finances Initiale'),
('LFR', 'Loi de Finances Rectificative'),
('MW', 'Mégawatt'),
('OGT', 'Opérations Globales du Trésor'),
('PIB', 'Produit Intérieur Brut'),
('PIP', 'Programme d''Investissements Publics'),
('PLF', 'Projet de Loi de Finances'),
('PTF', 'Partenaires Technique et Financier'),
('SADC', 'Southern African Development Community'),
('TAFPB', 'Taxe Annexe à l''IFPB'),
('TTM', 'Taxe sur les Transactions Mobiles'),
('TVA', 'Taxe sur la Valeur Ajoutée');


INSERT INTO glossaire (terme, definition) VALUES
('Souveraineté alimentaire', 'Capacité d''un pays à produire suffisamment de nourriture pour répondre aux besoins de sa population, en réduisant sa dépendance vis-à-vis des importations'),
('Transition énergétique', 'Processus de passage des énergies polluantes (charbon, pétrole) vers des énergies renouvelables (solaire, éolien), afin de réduire l''impact sur l''environnement et de garantir une production énergétique durable'),
('Zones Économiques Spéciales (ZES)', 'Zones où des conditions spéciales (avantages fiscaux, simplifications administratives) sont mises en place pour attirer les investisseurs et stimuler le développement économique'),
('Transition écologique', 'Ensemble des actions visant à protéger l''environnement, comme la réduction des émissions de carbone, le recyclage, ou l''utilisation d''énergies propres'),
('Soutenabilité des finances publiques', 'Capacité d''un pays à gérer ses finances de manière responsable, en évitant un endettement excessif tout en finançant des investissements nécessaires pour le développement durable'),
('Fonds de Contre–Valeur (FCV)', 'Fonds issus de dons ou d''aides financières, utilisés pour financer des projets spécifiques, comme le développement d''infrastructures ou le soutien à des secteurs prioritaires'),
('Indicateurs macroéconomiques', 'Données chiffrées, comme le taux de croissance ou l''inflation, qui permettent d''évaluer la santé économique d''un pays'),
('Taxe sur les Transactions Mobiles (TTM)', 'Impôt appliqué aux transferts d''argent, paiements et autres transactions effectués via des téléphones mobiles'),
('Taux de Pression Fiscale', 'Pourcentage des impôts collectés par rapport à la richesse totale produite dans le pays (PIB). Ce taux mesure l''effort fiscal supporté par les contribuables');