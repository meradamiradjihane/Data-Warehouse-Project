--1-- combien de non abonnée se sont abonnées 2024  
SELECT COUNT(DISTINCT u.id_utilisateur) AS Nombre_Utilisateurs_s_Abonne
FROM V_UTILISATEUR_NONAB u
JOIN Fait_Action_Utilisateur f ON u.id_utilisateur = f.ID_Utilisateur
JOIN Type_Action ta ON f.ID_Type_Action = ta.ID_Type_action
JOIN Dates d ON f.ID_Date = d.ID_dates
WHERE u.SiAbbone IS NULL and  d.ANNEE = 2024
  AND ta.Type_d_action = 'Abonnement';

-- 2--article les plus apprécié par leur temps de lecture
SELECT a.ID_article, a.Rubrique, a.Auteur_de_l_article, f.Temps_Lecture
FROM VUE_ACTION_UTILISATEUR f
JOIN Article a ON f.ID_Article = a.ID_article
WHERE f.Temps_Lecture IS NOT NULL
ORDER BY f.Temps_Lecture DESC;
--LIMIT 10; 

---3-- Rebrique apprécié par tranche d'age 
SELECT 
    CASE 
        WHEN u.Age BETWEEN 16 AND 24 THEN '16-24 ans'
        WHEN u.Age BETWEEN 25 AND 34 THEN '25-34 ans'
        WHEN u.Age BETWEEN 35 AND 44 THEN '35-44 ans'
        WHEN u.Age BETWEEN 45 AND 54 THEN '45-54 ans'
        WHEN u.Age BETWEEN 55 AND 70 THEN '55-70 ans'
        WHEN u.Age >= 70 THEN '70 ans et plus'
        ELSE 'Âge inconnu'
    END ,
    a.Rubrique,
    COUNT(f.ID_Article) AS Article_rubrique
FROM VUE_ACTION_UTILISATEUR f
JOIN Article a ON f.ID_Article = a.ID_article
GROUP BY 
    CASE 
        WHEN u.Age BETWEEN 16 AND 24 THEN '16-24 ans'
        WHEN u.Age BETWEEN 25 AND 34 THEN '25-34 ans'
        WHEN u.Age BETWEEN 35 AND 44 THEN '35-44 ans'
        WHEN u.Age BETWEEN 45 AND 54 THEN '45-54 ans'
        WHEN u.Age BETWEEN 55 AND 70 THEN '55-70 ans'    
        WHEN u.Age >= 70 THEN '70 ans et plus'
        ELSE 'Âge inconnu'
    END, 
    a.Rubrique;
---4-- nombre de consultations avant abonnement  
SELECT u.id_utilisateur, 
       COUNT(f.ID_Article) AS Nombre_Consultations_Avant_Abonnement
FROM V_UTILISATEUR_NONAB u
JOIN Vue_Action_Utilisateur f ON u.id_utilisateur = f.ID_Utilisateur
JOIN V_Dates_Abonnement vda ON u.id_utilisateur = vda.ID_Utilisateur
WHERE f.Annee < vda.Annee_Abonnement
GROUP BY u.id_utilisateur;

--- 5--mois de l'année ou y'a le plus d'abonnement en 2024
SELECT f.Mois, COUNT(f.ID_abonnement) AS Nombre_d_abonnements
FROM V_FAIT_ABONNEMENT f
JOIN V_Type_Abonnement ta ON f.ID_abonnement = ta.ID_abonnement
WHERE f.Annee = 2024
GROUP BY f.Mois 
ORDER BY Nombre_d_abonnements DESC;
--- 6-- type d'offre préfereé par nombres d'abonnements
SELECT 
    ta.Annuel, 
    ta.Trimestriel, 
    ta.Mensuel, 
    ta.Hebdomadaire, 
    ta.Offre_papier_annuel, 
    ta.Offre_papier_mensuel,
    COUNT(f.ID_Abonnement) AS Nombre_Abonnements
FROM 
    V_Fait_Abonnement f
JOIN 
    Type_d_abonnement ta ON f.ID_Abonnement = ta.ID_abonnement
WHERE 
    f.Annee = 2024
GROUP BY 
    ta.Annuel, 
    ta.Trimestriel, 
    ta.Mensuel, 
    ta.Hebdomadaire, 
    ta.Offre_papier_annuel, 
    ta.Offre_papier_mensuel
ORDER BY Nombre_Abonnements DESC;

--7-- nombre de resiliation 
SELECT 
    COUNT(CASE
            WHEN f.Duree_Abonnement < 
                 CASE 
                    WHEN ta.Annuel = 't' OR ta.Offre_papier_annuel = 't' THEN 300
                    WHEN ta.Trimestriel = 't' THEN 90
                    WHEN ta.Mensuel = 't' OR ta.Offre_papier_mensuel = 't' THEN 30
                    WHEN ta.Hebdomadaire = 't' THEN 7
                    ELSE 0
                 END
            THEN 1
            ELSE NULL
        END) AS Nombre_Resiliations
FROM V_Fait_abonnement f
JOIN Type_d_abonnement ta ON f.ID_Abonnement = ta.ID_abonnement
WHERE f.Annee = 2024;
--8-- nombre de consultation par entreprise et les benifice pour l'annnee 2024
SELECT 
    c.Entreprise,
    COUNT(c.ID_annonce) AS Nombre_Publicites_Vues,
    SUM(c.Benefice * 1) AS Benefice_Total  
FROM 
    V_Consulter_Type_Article_annonce_dans_publicite c
GROUP BY 
    c.Entreprise
ORDER BY 
    Benefice_Total DESC;
--9-- Identifier quels formats multimédias et quels emplacements d'annonces captent le plus l'attention des utilisateurs.

SELECT 
    tac.FORMAT_MULTIMEDIA AS Format_Mul,
    c.Emplacement AS Emplacement_Annonce,
    SUM(c.Temps_de_visionnage) AS Temps_de_Visionnage_Total
FROM 
    V_Consulter_Annonce_date c
JOIN 
    Type_d_article tac ON c.ID_type_article = tac.ID_type_article

GROUP BY 
    tac.FORMAT_MULTIMEDIA, 
    c.Emplacement
ORDER BY 
    Temps_de_Visionnage_Total DESC;
--10--  snapshot de la frequence de visionage 
SELECT 
    c.Entreprise,
    tac.FREQUENCE_DE_PUBLICATION AS Frequence_publication,
    c.Temps_de_visionnage,
    c.Annee,
    c.Mois,
    c.jour
FROM 
   V_Consulter_Annonce_date c
JOIN 
    Type_d_article tac ON c.ID_type_article = tac.ID_type_article
WHERE 
    c.Annee = 2024 AND c.Mois = 06 AND c.JOUR = 27











