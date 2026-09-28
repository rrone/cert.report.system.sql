USE `ayso1ref_services`;

SET GLOBAL local_infile=1;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `tmp.upgradesInProgress`;

CREATE TEMPORARY TABLE `tmp.upgradesInProgress` (
    `First_Name` TEXT,
    `Last_Name` TEXT,
    `Username` TEXT,
    `Email` TEXT,
    `SAR` TEXT,
    `Region` TEXT,
    `Archive_Date` TEXT,
    `Course_ID` TEXT,
    `Training` TEXT,
    `Course_Instance_ID` TEXT,
    `Status` TEXT,
    `TrainingDate` TEXT,
    `Completion_Date` TEXT,
    `Course_Expiry_Date` TEXT,
    `Accreditation_Expiry_Date` TEXT,
    `Progress_%` TEXT
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

LOAD DATA LOCAL INFILE '~/Soccer/_data/training-status-report-data.csv'
	INTO TABLE `tmp.upgradesInProgress`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

SELECT * FROM `tmp.upgradesInProgress`;

UPDATE `tmp.upgradesInProgress` SET `Username` = MID(`Username`, 6, 12);
UPDATE `tmp.upgradesInProgress` SET `First_Name` = PROPER_CASE(`First_Name`);
UPDATE `tmp.upgradesInProgress` SET `Last_Name` = PROPER_CASE(`Last_Name`);
UPDATE `tmp.upgradesInProgress` SET `TrainingDate` = format_date(SUBSTRING_INDEX(`TrainingDate`, ' ', 1));

ALTER TABLE `tmp.upgradesInProgress` 
DROP COLUMN `Archive_Date`,
DROP COLUMN `Status`,
DROP COLUMN `Completion_Date`,
DROP COLUMN `Course_Expiry_Date`,
DROP COLUMN `Accreditation_Expiry_Date`,
DROP COLUMN `Course_ID`;

ALTER TABLE `tmp.upgradesInProgress` 
CHANGE COLUMN `Username` `AdminID` VARCHAR(20) NULL DEFAULT NULL FIRST,
MODIFY COLUMN `SAR` TEXT AFTER `AdminID`,
ADD COLUMN `Section` text AFTER `SAR`,
ADD COLUMN `Area` text AFTER `Section`,
MODIFY COLUMN `Region` TEXT AFTER `Area`;

UPDATE `tmp.upgradesInProgress` SET 
	`Section` = REGEXP_SUBSTR(`SAR`, '[1-9999]+'),
	`Area` = REGEXP_SUBSTR(`SAR`, '[A-Z]+'),
	`Region` = REPLACE(`Region`, 'Region ', ''),
    `SAR`= CONCAT(`Section`, '/', `Area`, '/', `Region`);

UPDATE `tmp.upgradesInProgress` SET `Region` = REPLACE(`Region`, 'Area 5B', '');

-- ALTER TABLE `tmp.upgradesInProgress` MODIFY `Region` INTEGER;

UPDATE `tmp.upgradesInProgress` SET `Training`=REPLACE(`Training`, 'EspaÃ±ol', 'Español');

DELETE FROM `tmp.upgradesInProgress` WHERE `Training` LIKE '%Part 3 - Certification%';

DROP TABLE IF EXISTS `crs_rpt_ref_upgrades`;

CREATE TABLE `crs_rpt_ref_upgrades` SELECT * FROM
(SELECT DISTINCT ip.*, rc.`MY`
 FROM
    `tmp.upgradesInProgress` ip
        LEFT JOIN
    `crs_rpt_ref_certs` rc ON ip.`AdminID` = rc.`AdminID`) g
WHERE
	 NOT `Training` IN ('8U Official - Full In-Person Course', 'Regional Referee - Full In-Person Course', 'Regional Referee - Full In-Person Course - (Español) ', 'Regional Referee Companion Course  - Full In-Person Course') /* AND
     NOT `Progress_%` IN ('100%') AND 
    `TrainingDate` < DATE_SUB(CURDATE(), INTERVAL 0 DAY) */
ORDER BY `Section`, `Area`, `Training`, `Region`, `MY` DESC, `Last_Name`, `First_Name`, `TrainingDate`;    

ALTER TABLE `crs_rpt_ref_upgrades`
MODIFY COLUMN `MY` TEXT AFTER `AdminID`;

SELECT 
    *
FROM
    `crs_rpt_ref_upgrades`;