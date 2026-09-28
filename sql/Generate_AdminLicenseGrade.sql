USE `ayso1ref_services`;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `1.AdminLicenseGrade`;

CREATE TABLE `1.AdminLicenseGrade` SELECT *
    FROM
    `1.AdminInfo`;

CREATE INDEX `idx_1.AdminLicenseGrade_AdminID`  ON `1.AdminLicenseGrade` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DELETE FROM `1.AdminLicenseGrade` 
WHERE
    `AdminID` IS NULL;  
    
UPDATE `1.AdminLicenseGrade` SET `MY` = 'MY2017' WHERE `MY` IS NULL;

-- SELECT * FROM `1.AdminLicenseGrade`
-- WHERE `AdminID` IN ('27448-971078');

/* Bocanegra erroneous cert */ 
-- DELETE FROM `1.AdminLicenseGrade` 
-- WHERE
--     `AdminID` = '68354-528194'
--     AND `CertificationDesc` = 'National Referee';
     
/*Fichtelman duplicate */
-- DELETE FROM `1.AdminLicenseGrade` 
-- WHERE
--     `AdminID` = '55599-730572';   
    
/* Nichole Wade 1/P/1031 */
-- UPDATE `1.AdminLicenseGrade` 
-- SET 
--     `MY` = 'MY2022'
-- WHERE
--     `AdminID` = '14448-208552';

/*Ricardo Gonzalez Jr duplicate */
-- UPDATE `1.AdminLicenseGrade` 
-- SET
--     `AdminID` = '11844-920039'
-- WHERE 
-- `AdminID` IN ('53239-880774', '74625-322435', '42548-339555');

/* Al Prado test account */
-- DELETE FROM `1.AdminLicenseGrade`
-- WHERE 
-- 	`AdminID` = '89820-005656';
    
/* Jeffrey Garner */
-- UPDATE `1.AdminLicenseGrade` SET CertificationDesc = 'Advanced Referee', CertificationDate='2018-11-28' WHERE AdminID = '27448-971078';     
    
/* Jason Jimenez */
-- UPDATE `1.AdminLicenseGrade` SET CertificationDesc = 'Intermediate Referee', CertificationDate='2023-05-23' WHERE AdminID = '24651-567375';     
   
DELETE FROM `1.AdminLicenseGrade` 
WHERE NOT `CertificationDesc` LIKE '%Referee%'
	AND NOT `CertificationDesc` LIKE '%Official%';
	
UPDATE `1.AdminLicenseGrade`  SET `CertificationDesc` = 'Assistant Referee' WHERE `CertificationDesc` = 'Asst. Referee';
UPDATE `1.AdminLicenseGrade`  SET `CertificationDesc` = '8U Official' WHERE `CertificationDesc` = 'U-8 Official';

UPDATE `1.AdminLicenseGrade` 
SET 
    `Last_Name` = REPLACE(`Last_Name`, '-merged', '')
WHERE
    INSTR(`Last_Name`, '-merged') > 0;

DROP TABLE IF EXISTS `AdminLicenseGrade`;

CREATE TABLE `AdminLicenseGrade` SELECT DISTINCT `AdminID`,
    `MY`, 
    `Section`,
    `Area`,
    `Region`,
    `First_Name`,
    `Last_Name`,
    `DOB`,
    `Gender`,
    `Email`,
    `CertificationDesc`,
    `CertificationDate`
    FROM
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`) AND `MY` < @my, @rank + 1, 1) `rank`,
            @id:=CONCAT(`AdminID`),
            @my:=`MY`
    FROM
        (SELECT 
        *
    FROM
        `1.AdminLicenseGrade`
    ORDER BY `AdminID`, `MY` DESC, FIELD(`CertificationDesc`, 'National Referee', 'National 2 Referee', 'Advanced Referee', 'Intermediate Referee', 'Regional Referee', 'Regional Referee & Safe Haven Referee', 'Assistant Referee', 'Assistant Referee & Safe Haven Referee', '8U Official', 'U-8 Official & Safe Haven Referee', 'Z-Online 8U Official', ''),`CertificationDate`ASC) ordered
    GROUP BY `AdminID`) grouped
    WHERE  `rank` = 1
		AND `AdminID` <> ''
    ORDER BY CAST(`Section` AS UNSIGNED), `Area` , CAST(`Region` AS UNSIGNED), `Last_Name`, FIELD(`CertificationDesc`, 'National Referee', 'National 2 Referee', 'Advanced Referee', 'Intermediate Referee', 'Regional Referee', 'Regional Referee & Safe Haven Referee', 'Assistant Referee', 'Asst. Referee', 'Assistant Referee & Safe Haven Referee', '8U Official', 'U-8 Official & Safe Haven Referee', 'Z-Online 8U Official', ''), `Area`, `Region`, `Last_Name`;

DROP TABLE IF EXISTS `1.AdminLicenseGrade`;

ALTER TABLE `AdminLicenseGrade` 
RENAME TO  `1.AdminLicenseGrade`;

SELECT 
    *
FROM
    `1.AdminLicenseGrade`
ORDER BY `MY` DESC , FIELD(`CertificationDesc`,
        'National Referee',
        'National 2 Referee',
        'Advanced Referee',
        'Intermediate Referee',
        'Regional Referee',
        'Regional Referee & Safe Haven Referee',
        'Assistant Referee',
        'Assistant Referee & Safe Haven Referee',
        '8U Official',
        'U-8 Official & Safe Haven Referee',
        'Z-Online 8U Official',
        '') , `Area` , `Region` , `Last_Name`;
