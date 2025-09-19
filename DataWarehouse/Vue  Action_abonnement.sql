CREATE VIEW V_Utilisateur AS
SELECT 
    u.id_utilisateur,u.SiAbbone, u.Nom, u.Numero_Tel,u.Email,u.Age,u.Sexe,u.Localisation,
    u.Profession,u.Nombre_de_visite,u.Type_abonnement,u.Duree_de_vie,u.Historique_de_navigation,
    u.session_utilisateur
FROM 
      Utilisateur u
WHERE u.SiAbbone IS NOT NULL;


CREATE VIEW V_Utilisateur_Nonab AS
SELECT  u.id_utilisateur,u.SiAbbone, u.Nom, u.Numero_Tel,u.Email,u.Age,u.Sexe,u.Localisation,
    u.Profession,u.Nombre_de_visite,u.Type_abonnement,u.Duree_de_vie,u.Historique_de_navigation,
    u.session_utilisateur
FROM 
      Utilisateur u
WHERE u.SiAbbone IS NULL;
  

CREATE VIEW Vue_Action_Utilisateur AS
SELECT  F.ID_type_Action,
    F.ID_Utilisateur,F.ID_article,F.ID_type_article,F.ID_DATE,F.ID_Temps,
    F.Duree_Action,F.Temps_Lecture,F.Frequence,d.Jour,d.Mois,d.Annee,d.Semaine,d.Trimestre,d.Saison,d.Jour_ferie
FROM 
    Fait_Action_utilisateur F
JOIN 
    DATES D ON F.ID_Date = d.ID_DATES;


CREATE VIEW V_Fait_Abonnement AS
SELECT 
    f.ID_utilisateur,f.ID_abonnement,f.ID_date,f.ID_Temps,f.Duree_Abonnement,f.Prix_Abonnement,u.Nom,d.Annee,d.Mois
FROM 
    Fait_Abonnement f
JOIN 
    V_Utilisateur u ON f.ID_utilisateur = u.id_utilisateur
JOIN 
    V_Type_Abonnement tab ON f.ID_abonnement = tab.ID_abonnement
JOIN 
    Dates d ON f.ID_Date = d.ID_dates;

CREATE  VIEW V_Actions_Abonnement AS
SELECT f.ID_Utilisateur,
    f.ID_Article, 
    f.ID_Type_Action,f.ID_Date
FROM Fait_Action_Utilisateur f
JOIN Type_Action ta ON f.ID_Type_Action = ta.ID_Type_Action
WHERE ta.Type_d_action = 'Abonnement';

CREATE  VIEW  V_Dates_Abonnement AS
SELECT 
    f.ID_Utilisateur, 
    MIN(d.Annee) AS Annee_Abonnement

FROM V_Actions_Abonnement f
JOIN Dates d ON f.ID_Date = d.ID_dates
GROUP BY f.ID_Utilisateur;

CREATE VIEW V_Type_Abonnement AS
SELECT 
    ta.ID_abonnement,
    ta.Annuel,
    ta.Trimestriel,
    ta.Mensuel,
    ta.Hebdomadaire,
    ta.Offre_papier_annuel,
    ta.Offre_papier_mensuel
FROM 
    Type_d_abonnement ta;






