USE `ayso1ref_services`;

SET GLOBAL local_infile=1;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `all.AdminInfo`;

CREATE TABLE `all.AdminInfo` (
    `Textbox7` TEXT,
    `Textbox80` TEXT,
    `Textbox9` TEXT,
    `Textbox17` TEXT,
    `Section` TEXT,
    `Area` TEXT,
    `Club_ID` TEXT,
    `Admin_ID` TEXT,
    `AdminID` TEXT,
    `AdminAltID` TEXT,
    `First_Name` TEXT,
    `Last_Name` TEXT,
    `DOB` TEXT,
    `Gender` TEXT,
    `Email` TEXT,
    `Address` TEXT,
    `City` TEXT,
    `PostalCode` TEXT,
    `LicenseLevel` TEXT,
    `Risk_Submit_Date` TEXT,
    `MY` TEXT
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2026.AdminLicenseGrade.csv'
	INTO TABLE `all.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `all.AdminInfo` SET `MY` = 'MY2026';   

DROP TABLE IF EXISTS `tmp.AdminInfo`;

CREATE TEMPORARY TABLE `tmp.AdminInfo` (
  `﻿Textbox7` text,
  `Textbox80` text,
  `Textbox9` text,
  `Textbox17` text,
  `Section` text,
  `Area` text,
  `Club_ID` text,
  `Admin_ID` text,
  `AdminID` text,
  `AdminAltID` text,
  `First_Name` text,
  `Last_Name` text,
  `DOB` text,
  `Gender` text,
  `Email` text,
  `Address` text,
  `City` text,
  `PostalCode` text,
  `LicenseLevel` text,
  `Risk_Submit_Date` text,
  `MY` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2025.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2025';    

INSERT INTO `all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2024.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2024';    

INSERT INTO `all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2023.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2023';    

INSERT INTO `all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;
    
LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2022.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2022';    

INSERT INTO `all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;
       
LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2021.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2021';    

INSERT INTO `all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2020.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2020';    

INSERT INTO `all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;
    
ALTER TABLE `all.AdminInfo` 
DROP COLUMN `Admin_ID`,
DROP COLUMN `AdminAltID`,
DROP COLUMN `Textbox17`,
DROP COLUMN `Textbox9`,
DROP COLUMN `Textbox80`,
DROP COLUMN `Textbox7`,
CHANGE COLUMN `Club_ID` `Region` TEXT NULL DEFAULT NULL,
ADD COLUMN `State` TEXT NULL AFTER `City`,
CHANGE COLUMN `Risk_Submit_Date` `CertificationDate` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `LicenseLevel` `CertificationDesc` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `AdminID` `AdminID` VARCHAR(20) NULL DEFAULT NULL FIRST,
CHANGE COLUMN `MY` `MY` TEXT NULL DEFAULT NULL AFTER `AdminID`;

CREATE INDEX `idx_all.AdminInfo_AdminID`  ON `all.AdminInfo` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DELETE FROM `all.AdminInfo` WHERE `AdminID` IS NULL;
DELETE FROM `all.AdminInfo` WHERE `CertificationDesc` = '';
DELETE FROM `all.AdminInfo` WHERE `Region` LIKE '%DO NOT USE%';
DELETE FROM `all.AdminInfo` WHERE `Region` LIKE '%Test%';
DELETE FROM `all.AdminInfo` WHERE `Region` LIKE '% MY%';

UPDATE `all.AdminInfo` 
SET 
    `Section` = CAST(REGEXP_REPLACE(`Section`, '[^0-9]', '') AS UNSIGNED);
UPDATE `all.AdminInfo` 
SET 
    `Area` = SUBSTRING_INDEX(`Area`, ' ', 2) WHERE `Area` LIKE '% MY%';
UPDATE `all.AdminInfo` 
SET 
    `Area` = RIGHT(SUBSTRING_INDEX(SUBSTRING_INDEX(`Area`, ' ', 2), ' ', -1), 1);
UPDATE `all.AdminInfo` 
SET 
    `Region` = `Area` WHERE `Region` LIKE '%Competitive%';
UPDATE `all.AdminInfo` 
SET 
    `Region` = SUBSTRING_INDEX(`Region`, ' ', -2) WHERE SUBSTRING_INDEX(`Region`, ' ', -1) REGEXP '^[[:digit:]]+$';

UPDATE `all.AdminInfo` 
SET 
    `Region` = SUBSTRING_INDEX(`Region`, ' ', 2) WHERE SUBSTRING_INDEX(`Region`, ' ', -1) REGEXP '^[[:alpha:]]+$';
UPDATE `all.AdminInfo` 
SET 
    `Region` = SUBSTRING_INDEX(`Region`, ' ', -1); 

SELECT * FROM `all.AdminInfo`; 
UPDATE `all.AdminInfo` 
SET 
    `DOB` = format_date(`DOB`);
UPDATE `all.AdminInfo` 
SET 
    `State` = STATE(`PostalCode`);
UPDATE `all.AdminInfo` 
SET 
    `CertificationDate` = format_date(`CertificationDate`);  
DELETE FROM `all.AdminInfo` WHERE `Section` IN ('-1', '80', '90');
DELETE FROM `all.AdminInfo` WHERE `Region` IN ('9695');
DELETE FROM `all.AdminInfo` WHERE `Region` LIKE 'Archived';
UPDATE `all.AdminInfo` SET `CertificationDesc` = TRIM(`CertificationDesc`);

UPDATE `all.AdminInfo` 
SET 
    `Last_Name` = REPLACE(`Last_Name`, '-merged', '')
WHERE
    INSTR(`Last_Name`, '-merged') > 0;
    
-- /* Leo Parker MY2021 */
DELETE FROM `all.AdminInfo` WHERE `AdminId` = '97888-449491';

DROP TABLE IF EXISTS `tmp_AdminInfo`;

CREATE TABLE `tmp_AdminInfo` SELECT * FROM
    `all.AdminInfo`
	ORDER BY CAST(`Section` AS UNSIGNED) , `Area` , `Region`, `AdminID` , `MY` DESC , FIELD(`CertificationDesc`,
        'National Referee',
        'Advanced Referee',
        'Intermediate Referee',
        'Regional Referee',
        'Asst. Referee',
        '8U Official',
        'National Coach',
        'Advanced (19U) Coach',
        'Intermediate (14U) Coach',
        '12U Coach',
        '10U Coach',
        '8U Coach',
        '8U Soccer Adventure',
        '6U Coach',
        '6U Soccer Exploration',
        'Playground/Schoolyard Activity Leader',
        'Kickstart Soccer'), `CertificationDate` ASC, `Last_Name`;

ALTER TABLE `tmp_AdminInfo` 
ADD COLUMN `SAR` TEXT NULL AFTER `MY`;
UPDATE `tmp_AdminInfo` SET `SAR` = CONCAT(`Section`,'/',`Area`,'/',`Region`);

DROP TABLE IF EXISTS `all.AdminInfo`;

RENAME TABLE `tmp_AdminInfo` TO `all.AdminInfo`;        
UPDATE `all.AdminInfo` SET `Region` = '' WHERE `Region` IN ('-1');
UPDATE `all.AdminInfo` SET `CertificationDesc` = 'Assistant Referee' WHERE `CertificationDesc` = 'Asst. Referee';

SELECT * FROM `all.AdminInfo`;

ALTER TABLE `all.AdminInfo` MODIFY COLUMN `Section` INT;

/************************************/

DROP TABLE IF EXISTS `ref.AdminInfo`;

CREATE TABLE `ref.AdminInfo` SELECT distinct `AdminID`, `MY`, `SAR`, `Section`, `Gender`, `DOB`, `CertificationDesc`, `CertificationDate` FROM (
SELECT *, 
           ROW_NUMBER() OVER (PARTITION BY `AdminID` ORDER BY CertificationDate DESC) as row_num
    FROM `all.AdminInfo`
) t
WHERE row_num = 1 AND (`CertificationDesc` LIKE '%Referee%' OR `CertificationDesc` LIKE '%Official%') 
ORDER BY `Section`, FIELD(`CertificationDesc`,'National Referee' , 'Advanced Referee',
        'Intermediate Referee', 'Regional Referee', '8U Official', 'Assistant Referee'), `SAR`, `CertificationDate` DESC;

ALTER TABLE `ref.AdminInfo` MODIFY COLUMN `Section` INT;

SELECT DISTINCT * FROM `ref.AdminInfo`;
SELECT DISTINCT * FROM `ref.AdminInfo` WHERE Gender = 'M';
SELECT DISTINCT * FROM `ref.AdminInfo`  WHERE Gender = 'F';

-- SELECT Adult Male referees
SELECT * 
FROM `ref.AdminInfo` 
WHERE DOB <= CURDATE() - INTERVAL 18 YEAR AND `MY` = 'MY2025' AND `Gender`='M';

-- SELECT Adult Feale referees
SELECT * 
FROM `ref.AdminInfo` 
WHERE DOB <= CURDATE() - INTERVAL 18 YEAR AND `MY` = 'MY2025' AND `Gender`='F';

-- SELECT Youth Male referees
SELECT * 
FROM `ref.AdminInfo` 
WHERE DOB > CURDATE() - INTERVAL 18 YEAR AND `MY` = 'MY2025' AND `Gender`='M';

-- SELECT Youth Female referees
SELECT * 
FROM `ref.AdminInfo` 
WHERE DOB > CURDATE() - INTERVAL 18 YEAR AND `MY` = 'MY2025' AND `Gender`='F';

/************************************/

DROP TABLE IF EXISTS `1.AdminInfo`;

CREATE TABLE `1.AdminInfo` SELECT DISTINCT * FROM
    `all.AdminInfo`
WHERE
    `Section` = '1'
ORDER BY CAST(`Section` AS UNSIGNED), `Area`, CAST(`Region` AS UNSIGNED), `Last_Name`;

ALTER TABLE `1.AdminInfo` 
DROP COLUMN `Address`,
CHANGE COLUMN `City` `City` TEXT NULL DEFAULT NULL AFTER `Last_Name`,
CHANGE COLUMN `State` `State` TEXT NULL DEFAULT NULL AFTER `City`,
CHANGE COLUMN `PostalCode` `PostalCode` TEXT NULL DEFAULT NULL AFTER `State`;

DROP TABLE IF EXISTS `crs_admin_info`;

CREATE TABLE `crs_admin_info` SELECT DISTINCT * FROM
    `all.AdminInfo`
WHERE
    (`CertificationDesc` LIKE ('%Referee%')
        OR `CertificationDesc` LIKE ('%Official%'))
        AND `Section` = 1
ORDER BY CAST(`Section` AS UNSIGNED), `Area`, `Region`, `AdminID`, `MY` DESC, `CertificationDesc` ASC, FIELD(`CertificationDesc`,
        'National Referee',
        'Advanced Referee',
        'Intermediate Referee'),  `Last_Name`;

ALTER TABLE `crs_admin_info` 
DROP COLUMN `SAR`;

SELECT 
    *
FROM
    `1.AdminInfo`;

SELECT 
    *
FROM
    `crs_admin_info`;
    
SELECT 
    *
FROM
    `all.AdminInfo`
WHERE
    `CertificationDate` >= DATE_SUB(NOW(), INTERVAL 60 DAY)
        AND `CertificationDesc` IN ('National Referee' , 'Advanced Referee',
        'Intermediate Referee')
ORDER BY CAST(`Section` AS UNSIGNED), `Area`, CAST(`Region` AS UNSIGNED), FIELD(`CertificationDesc`,'National Referee' , 'Advanced Referee',
        'Intermediate Referee'), `CertificationDate`, `Last_Name`;

SELECT 
    *
FROM
    `1.AdminInfo`
WHERE
    `CertificationDate` >= DATE_SUB(NOW(), INTERVAL 60 DAY)
        AND `CertificationDesc` IN ('National Referee' , 'Advanced Referee',
        'Intermediate Referee')
ORDER BY CAST(`Section` AS UNSIGNED), `Area`, CAST(`Region` AS UNSIGNED), FIELD(`CertificationDesc`,'National Referee' , 'Advanced Referee',
        'Intermediate Referee'), `CertificationDate`, `Last_Name`;
            
