CREATE VIEW vue_programmes_investissement AS
SELECT 
    pi.id,
    ss.nom as sous_secteur,
    cp.nom_categorie as categorie_programme,
    pi.description,
    pi.details,
    a.annee,
    pi.source_financement,
    pi.montant_estime
FROM programmes_investissement pi
JOIN categories_programmes cp ON pi.categorie_programme_id = cp.id
JOIN sous_secteurs ss ON cp.sous_secteur_id = ss.id
JOIN annees_budgetaires a ON pi.annee_id = a.id;


-- 1. Vue pour les indicateurs macroéconomiques
CREATE OR REPLACE VIEW vue_indicateurs_macroeconomiques AS
SELECT 
    a.annee,
    im.pib_nominal,
    im.taux_croissance,
    im.inflation,
    im.ratio_depenses_publiques,
    im.solde_global,
    im.solde_primaire,
    im.taux_change_usd,
    im.taux_change_eur,
    im.taux_investissement_public,
    im.taux_investissement_prive,
    im.taux_pression_fiscale
FROM indicateurs_macroeconomiques im
JOIN annees_budgetaires a ON im.annee_id = a.id
ORDER BY a.annee;

-- 2. Vue pour la croissance sectorielle
CREATE OR REPLACE VIEW vue_croissance_sectorielle AS
SELECT 
    a.annee,
    se.nom as secteur,
    ss.nom as sous_secteur,
    cs.taux_croissance
FROM croissance_sectorielle cs
JOIN annees_budgetaires a ON cs.annee_id = a.id
JOIN sous_secteurs ss ON cs.sous_secteur_id = ss.id
JOIN secteurs_economiques se ON ss.secteur_id = se.id
ORDER BY se.nom, ss.nom, a.annee;

-- 3. Vue pour les recettes totales par catégorie
CREATE OR REPLACE VIEW vue_recettes_totales AS
SELECT 
    a.annee,
    cr.nom as categorie_recette,
    SUM(rd.montant) as montant_total
FROM recettes_detaillees rd
JOIN annees_budgetaires a ON rd.annee_id = a.id
JOIN types_impots ti ON rd.type_impot_id = ti.id
JOIN categories_recettes cr ON ti.categorie_recette_id = cr.id
GROUP BY a.annee, cr.nom
ORDER BY a.annee, cr.nom;

-- 4. Vue détaillée des recettes fiscales intérieures
CREATE OR REPLACE VIEW vue_recettes_fiscales_interieures AS
SELECT 
    a.annee,
    ti.nom as type_impot,
    rd.montant
FROM recettes_detaillees rd
JOIN annees_budgetaires a ON rd.annee_id = a.id
JOIN types_impots ti ON rd.type_impot_id = ti.id
JOIN categories_recettes cr ON ti.categorie_recette_id = cr.id
WHERE cr.code = 'FISC_INT'
ORDER BY a.annee, rd.montant DESC;

-- 5. Vue détaillée des recettes douanières
CREATE OR REPLACE VIEW vue_recettes_douanieres AS
SELECT 
    a.annee,
    ti.nom as type_droit_taxe,
    rd.montant
FROM recettes_detaillees rd
JOIN annees_budgetaires a ON rd.annee_id = a.id
JOIN types_impots ti ON rd.type_impot_id = ti.id
JOIN categories_recettes cr ON ti.categorie_recette_id = cr.id
WHERE cr.code = 'DOUANES'
ORDER BY a.annee, rd.montant DESC;

-- 6. Vue pour les dépenses totales par catégorie
CREATE OR REPLACE VIEW vue_depenses_totales AS
SELECT 
    a.annee,
    td.nom as type_depense,
    td.categorie,
    dd.montant
FROM depenses_detaillees dd
JOIN annees_budgetaires a ON dd.annee_id = a.id
JOIN types_depenses td ON dd.type_depense_id = td.id
ORDER BY a.annee, td.categorie, dd.montant DESC;

-- 7. Vue pour le budget des ministères
CREATE OR REPLACE VIEW vue_budget_ministères AS
SELECT 
    a.annee,
    m.nom as ministere,
    m.type,
    bm.montant,
    ROUND((bm.montant / (SELECT SUM(montant) FROM budgets_ministeres WHERE annee_id = a.id)) * 100, 2) as pourcentage_total
FROM budgets_ministeres bm
JOIN annees_budgetaires a ON bm.annee_id = a.id
JOIN ministeres m ON bm.ministere_id = m.id
ORDER BY a.annee, bm.montant DESC;

-- 8. Vue pour les ministères avec plus gros budgets
CREATE OR REPLACE VIEW vue_top_ministères_budget AS
SELECT 
    a.annee,
    m.nom as ministere,
    bm.montant,
    RANK() OVER (PARTITION BY a.annee ORDER BY bm.montant DESC) as rang
FROM budgets_ministeres bm
JOIN annees_budgetaires a ON bm.annee_id = a.id
JOIN ministeres m ON bm.ministere_id = m.id
WHERE bm.montant > 0;

-- 9. Vue pour l'évolution des budgets ministériels
CREATE OR REPLACE VIEW vue_evolution_budgets AS
SELECT 
    m.nom as ministere,
    MAX(CASE WHEN a.annee = 2024 THEN bm.montant END) as budget_2024,
    MAX(CASE WHEN a.annee = 2025 THEN bm.montant END) as budget_2025,
    COALESCE(MAX(CASE WHEN a.annee = 2025 THEN bm.montant END) - MAX(CASE WHEN a.annee = 2024 THEN bm.montant END), 0) as evolution_absolue,
    CASE 
        WHEN MAX(CASE WHEN a.annee = 2024 THEN bm.montant END) > 0 THEN
            ROUND(((MAX(CASE WHEN a.annee = 2025 THEN bm.montant END) - MAX(CASE WHEN a.annee = 2024 THEN bm.montant END)) / MAX(CASE WHEN a.annee = 2024 THEN bm.montant END)) * 100, 2)
        ELSE 0
    END as evolution_pourcentage
FROM budgets_ministeres bm
JOIN annees_budgetaires a ON bm.annee_id = a.id
JOIN ministeres m ON bm.ministere_id = m.id
WHERE a.annee IN (2024, 2025)
GROUP BY m.id, m.nom
HAVING budget_2024 > 0 OR budget_2025 > 0
ORDER BY ABS(evolution_absolue) DESC;

-- 10. Vue pour le déficit budgétaire
CREATE OR REPLACE VIEW vue_deficit_budgetaire AS
SELECT 
    a.annee,
    db.recettes_total,
    db.depenses_total,
    db.deficit,
    db.deficit_pib,
    db.financement_interieur,
    db.financement_exterieur,
    ROUND((db.deficit / db.depenses_total) * 100, 2) as deficit_pourcentage_depenses
FROM deficit_budgetaire db
JOIN annees_budgetaires a ON db.annee_id = a.id;

-- 11. Vue pour la dette publique
CREATE OR REPLACE VIEW vue_dette_publique AS
SELECT 
    a.annee,
    dp.type_dette,
    dp.principal,
    dp.interets,
    dp.taux_interet_moyen,
    COALESCE(dp.principal, 0) + COALESCE(dp.interets, 0) as service_dette_total
FROM dette_publique dp
JOIN annees_budgetaires a ON dp.annee_id = a.id
ORDER BY a.annee, dp.type_dette;

-- 12. Vue pour les postes budgétaires autorisés
CREATE OR REPLACE VIEW vue_postes_budgetaires AS
SELECT 
    m.nom as ministere,
    pb.postes_autorises,
    ROUND((pb.postes_autorises / (SELECT SUM(postes_autorises) FROM postes_budgetaires)) * 100, 2) as pourcentage_total
FROM postes_budgetaires pb
JOIN ministeres m ON pb.ministere_id = m.id
ORDER BY pb.postes_autorises DESC;

-- 13. Vue pour les programmes d'investissement par secteur
CREATE OR REPLACE VIEW vue_programmes_investissement_secteur AS
SELECT 
    a.annee,
    se.nom as secteur_economique,
    ss.nom as sous_secteur,
    cp.nom_categorie as categorie_programme,
    pi.description,
    pi.details,
    pi.source_financement,
    pi.montant_estime
FROM programmes_investissement pi
JOIN categories_programmes cp ON pi.categorie_programme_id = cp.id
JOIN sous_secteurs ss ON cp.sous_secteur_id = ss.id
JOIN secteurs_economiques se ON ss.secteur_id = se.id
JOIN annees_budgetaires a ON pi.annee_id = a.id
ORDER BY se.nom, ss.nom, cp.nom_categorie;

-- 14. Vue pour le résumé exécutif
CREATE OR REPLACE VIEW vue_resume_executif AS
SELECT 
    a.annee,
    im.pib_nominal,
    im.taux_croissance,
    im.taux_pression_fiscale,
    (SELECT SUM(montant) FROM recettes_detaillees WHERE annee_id = a.id) as recettes_total,
    (SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id) as depenses_total,
    db.deficit,
    db.deficit_pib,
    (SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id AND type_depense_id IN 
        (SELECT id FROM types_depenses WHERE categorie = 'INVESTISSEMENT')) as investissements_total
FROM indicateurs_macroeconomiques im
JOIN annees_budgetaires a ON im.annee_id = a.id
LEFT JOIN deficit_budgetaire db ON db.annee_id = a.id
ORDER BY a.annee;

-- 15. Vue pour les ratios budgétaires clés
CREATE OR REPLACE VIEW vue_ratios_budgetaires AS
SELECT 
    a.annee,
    -- Ratio dépenses/PIB
    ROUND(((SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id) / im.pib_nominal) * 100, 2) as depenses_pib,
    
    -- Ratio recettes/PIB
    ROUND(((SELECT SUM(montant) FROM recettes_detaillees WHERE annee_id = a.id) / im.pib_nominal) * 100, 2) as recettes_pib,
    
    -- Ratio investissements/dépenses totales
    ROUND(((SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id AND type_depense_id IN 
        (SELECT id FROM types_depenses WHERE categorie = 'INVESTISSEMENT')) / 
        (SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id)) * 100, 2) as investissements_depenses,
    
    -- Ratio masse salariale/recettes fiscales
    ROUND(((SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id AND type_depense_id IN 
        (SELECT id FROM types_depenses WHERE code = 'SOLDE')) / 
        (SELECT SUM(montant) FROM recettes_detaillees WHERE annee_id = a.id AND type_impot_id IN 
        (SELECT id FROM types_impots WHERE categorie_recette_id = 
        (SELECT id FROM categories_recettes WHERE code = 'FISC_INT')))) * 100, 2) as masse_salariale_recettes

FROM indicateurs_macroeconomiques im
JOIN annees_budgetaires a ON im.annee_id = a.id
ORDER BY a.annee;

-- 16. Vue pour les dispositions fiscales regroupées
CREATE OR REPLACE VIEW vue_dispositions_fiscales AS
SELECT 
    type_impot,
    disposition,
    article,
    entree_vigueur
FROM dispositions_fiscales
ORDER BY type_impot, article;

-- 17. Vue pour les performances sectorielles comparées
CREATE OR REPLACE VIEW vue_performances_sectorielles AS
SELECT 
    ss.nom as sous_secteur,
    se.nom as secteur,
    MAX(CASE WHEN a.annee = 2024 THEN cs.taux_croissance END) as croissance_2024,
    MAX(CASE WHEN a.annee = 2025 THEN cs.taux_croissance END) as croissance_2025,
    MAX(CASE WHEN a.annee = 2025 THEN cs.taux_croissance END) - MAX(CASE WHEN a.annee = 2024 THEN cs.taux_croissance END) as evolution
FROM croissance_sectorielle cs
JOIN annees_budgetaires a ON cs.annee_id = a.id
JOIN sous_secteurs ss ON cs.sous_secteur_id = ss.id
JOIN secteurs_economiques se ON ss.secteur_id = se.id
WHERE a.annee IN (2024, 2025)
GROUP BY ss.id, ss.nom, se.nom
ORDER BY se.nom, ABS(evolution) DESC;

-- 18. Vue pour la répartition géographique des investissements
CREATE OR REPLACE VIEW vue_investissements_par_region AS
SELECT 
    cp.nom_categorie as type_investissement,
    pi.description,
    pi.source_financement,
    CASE 
        WHEN pi.description LIKE '%sud%' THEN 'Région Sud'
        WHEN pi.description LIKE '%Antananarivo%' THEN 'Analamanga'
        WHEN pi.description LIKE '%Toamasina%' THEN 'Atsinanana'
        ELSE 'National'
    END as region_impliquee,
    COUNT(*) as nombre_projets
FROM programmes_investissement pi
JOIN categories_programmes cp ON pi.categorie_programme_id = cp.id
GROUP BY cp.nom_categorie, pi.description, pi.source_financement, region_impliquee
ORDER BY region_impliquee, type_investissement;

-- 19. Vue pour le tableau de bord exécutif
CREATE OR REPLACE VIEW vue_tableau_bord_executif AS
SELECT 
    a.annee,
    -- Indicateurs économiques
    im.taux_croissance,
    im.inflation,
    im.taux_pression_fiscale,
    
    -- Indicateurs budgétaires
    (SELECT SUM(montant) FROM recettes_detaillees WHERE annee_id = a.id) as recettes_total,
    (SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id) as depenses_total,
    db.deficit,
    db.deficit_pib,
    
    -- Indicateurs d'investissement
    (SELECT SUM(montant) FROM depenses_detaillees WHERE annee_id = a.id AND type_depense_id IN 
        (SELECT id FROM types_depenses WHERE categorie = 'INVESTISSEMENT')) as investissements_total,
    
    -- Indicateurs de dette
    (SELECT SUM(interets) FROM dette_publique WHERE annee_id = a.id) as interets_dette_total

FROM annees_budgetaires a
JOIN indicateurs_macroeconomiques im ON a.id = im.annee_id
LEFT JOIN deficit_budgetaire db ON db.annee_id = a.id
ORDER BY a.annee;