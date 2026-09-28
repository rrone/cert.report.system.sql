CREATE DEFINER=`s2vzjyga9n1ho`@`localhost` PROCEDURE `RefreshRefereeInstructors`(MemYear TEXT)
BEGIN

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `crs_ri`;

CREATE TABLE `crs_ri` SELECT * FROM
    `1.RefInstructors.20240828`;
    
ALTER TABLE `crs_ri`
DROP COLUMN `AYSOID`;    

INSERT INTO `crs_ri` SELECT `AdminID`,
	`FIRST_NAME` AS `First Name`,
    `LAST_NAME` AS `Last Name`,
    `Certification_Desc` AS `CertificationDesc`,
    `Certification_Date` AS `CertificationDate`
FROM `1.Completed_Upgrades`
WHERE `Certification_Desc` LIKE '%Instructor';

SET @id:= '';

DROP TABLE IF EXISTS `crs_rpt_ri`;

CREATE TABLE `crs_rpt_ri` SELECT DISTINCT `AdminID`,
    `MY`,
    `SAR`,
    `Section`,
    `Area`,
    `Region`,
    `First_Name`,
    `Last_Name`,
    `City`,
    `State`,
    `Zipcode`,
    `Cell_Phone`,
    `DOB`,
    `Gender`,
    LOWER(`Email`) AS `Email`,
    `CertDesc` AS `CertificationDesc`,
    `CertDate` AS `CertificationDate`,
    `Safe_Haven_Date`,
    `Concussion_Awareness_Date`,
    `Sudden_Cardiac_Arrest_Date`,
    `LiveScan_Date`,
    `SafeSport_Date`,
	`SafeSport_Expire_Date`,    
    `Risk_Status`,
    `Risk_Expire_Date`,
    IF(`MY` >= MemYear
            AND NOT ISNULL(`Safe_Haven_Date`)
            AND NOT ISNULL(`Concussion_Awareness_Date`)
            AND NOT ISNULL(`Sudden_Cardiac_Arrest_Date`)
            AND NOT `SafeSport_Date`  IN ('', 'Expired')
            
            AND NOT ISNULL(`Risk_Status`)
            AND NOT `Risk_Status` IN ('Expired' , 'None'),
        'Yes',
        '') AS `Current` FROM
    (SELECT 
        *
    FROM
        (SELECT 
        rc.*,
		ri.`CertificationDesc` AS `CertDesc`,
		ri.`CertificationDate` AS `CertDate`,
		ROW_NUMBER() OVER (PARTITION BY rc.`AdminID` 
		ORDER BY FIELD(ri.`CertificationDesc`,'National Referee Instructor' , 'Advanced Referee Instructor', 'Intermediate Referee Instructor', 'Regional Referee Instructor')) AS `id`
    FROM
        `crs_rpt_ref_certs` rc
    LEFT JOIN `crs_ri` ri ON ri.`AdminID` = rc.`AdminID`
    WHERE
        NOT rc.`AdminID` IS NULL
        AND NOT ISNULL(ri.`CertificationDesc`)
        AND ri.`CertificationDesc` IN ('National Referee Instructor', 'Advanced Referee Instructor', 'Intermediate Referee Instructor', 'Regional Referee Instructor')
    ) g
WHERE
        g.`id` = 1        
ORDER BY `Section` , `Area` , FIELD(`CertificationDesc`,
        'National Referee Instructor',
        'Advanced Referee Instructor',
        'Intermediate Referee Instructor',
        'Regional Referee Instructor',
        '') , `Region` , `Last_Name`) t;
 
SELECT 
    *
FROM
    `crs_rpt_ri`;

SELECT DISTINCT
    *
FROM
    `crs_rpt_ri`
WHERE
    `Current` = 'Yes';

SELECT DISTINCT
    *
FROM
    `crs_rpt_ri`
WHERE
    `Current` = 'Yes'
        AND `CertificationDesc` LIKE 'National%'; 
 
END