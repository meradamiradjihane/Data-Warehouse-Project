CREATE VIEW V_Consulter_Annonce_date AS
SELECT 
    c.ID_annonce,c.ID_utilisateur,c.ID_article,c.ID_type_article,c.ID_date, c.ID_temps,c.Temps_de_visionnage,
    a.Entreprise,a.Type_annonce,a.Emplacement,a.Benefice,
    d.Jour,d.Mois,d.Annee,d.Semaine,d.Trimestre,d.Saison,d.Jour_ferie
FROM 
    Consulter_publicite c
JOIN 
Annonce a ON c.ID_annonce = a.ID_annonce
JOIN 
DATES d ON c.ID_date = d.ID_dates;


CREATE VIEW V_Consulter_Type_Article_annonce_dans_publicite AS
SELECT 
    c.ID_annonce,c.ID_utilisateur,c.ID_article,c.ID_type_article,c.ID_date,c.ID_temps,c.Temps_de_visionnage,
    tar.Frequence_publication,tar.duree_moyenne_par_consomation,tar.ACCESSIBILITE,tar.PUBLIC_CIBLE,
    a.Entreprise,a.Type_annonce,a.Emplacement,a.Benefice
FROM 
 
    Consulter_publicite c
JOIN 
    Type_d_article tar ON c.ID_type_article = tar.ID_type_article
JOIN 
    Annonce a ON c.ID_annonce = a.ID_annonce;

