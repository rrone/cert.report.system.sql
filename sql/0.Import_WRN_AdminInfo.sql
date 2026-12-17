USE `ayso1ref_services`;

SET GLOBAL local_infile=1;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `wrn.all.AdminInfo`;

CREATE TABLE `wrn.all.AdminInfo` (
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
	INTO TABLE `wrn.all.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `wrn.all.AdminInfo` SET `MY` = 'MY2026';   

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

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2024.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2024';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2023.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2023';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;
    
TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2022.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2022';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;
       
TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2021.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2021';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2020.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2020';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;
    
TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2019.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2019';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2018.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2018';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.AdminInfo`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/all.2017.AdminLicenseGrade.csv'
	INTO TABLE `tmp.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `tmp.AdminInfo` SET `MY` = 'MY2017';    

INSERT INTO `wrn.all.AdminInfo`
SELECT b.*
FROM `tmp.AdminInfo`   b
LEFT JOIN `wrn.all.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

ALTER TABLE `wrn.all.AdminInfo` 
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

CREATE INDEX `idx_wrn.all.AdminInfo_AdminID`  ON `wrn.all.AdminInfo` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DELETE FROM `wrn.all.AdminInfo` WHERE `AdminID` IS NULL;
DELETE FROM `wrn.all.AdminInfo` WHERE `Region` LIKE '%DO NOT USE%';
DELETE FROM `wrn.all.AdminInfo` WHERE `Region` LIKE '%Test%';
DELETE FROM `wrn.all.AdminInfo` WHERE `Region` LIKE '% MY%';
DELETE FROM `wrn.all.AdminInfo` WHERE `Section` IN ('-1', '80', '90');
DELETE FROM `wrn.all.AdminInfo` WHERE `Region` IN ('9695');
DELETE FROM `wrn.all.AdminInfo` WHERE `Region` LIKE 'Archived';
DELETE FROM `wrn.all.AdminInfo` WHERE `First_Name` LIKE '*Test*';
DELETE FROM `wrn.all.AdminInfo` WHERE `Gender` IN ('X','M');
DELETE FROM `wrn.all.AdminInfo` WHERE `CertificationDesc` = '';
DELETE FROM `wrn.all.AdminInfo` WHERE `CertificationDesc` IN (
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
    'Kickstart Soccer');
DELETE FROM `wrn.all.AdminInfo` WHERE `CertificationDate` = '';
-- DELETE FROM `wrn.all.AdminInfo` WHERE `CertificationDate` < '1980-01-01';

UPDATE `wrn.all.AdminInfo` SET `CertificationDesc` = TRIM(`CertificationDesc`);

UPDATE `wrn.all.AdminInfo` 
SET 
    `Last_Name` = REPLACE(`Last_Name`, '-merged', '')
WHERE
    INSTR(`Last_Name`, '-merged') > 0;

UPDATE `wrn.all.AdminInfo` 
SET 
    `Section` = CAST(REGEXP_REPLACE(`Section`, '[^0-9]', '') AS UNSIGNED);
UPDATE `wrn.all.AdminInfo` 
SET 
    `Area` = SUBSTRING_INDEX(`Area`, ' ', 2) WHERE `Area` LIKE '% MY%';
UPDATE `wrn.all.AdminInfo` 
SET 
    `Area` = RIGHT(SUBSTRING_INDEX(SUBSTRING_INDEX(`Area`, ' ', 2), ' ', -1), 1);
UPDATE `wrn.all.AdminInfo` 
SET 
    `Region` = `Area` WHERE `Region` LIKE '%Competitive%';

-- UPDATE `wrn.all.AdminInfo` 
-- SET 
--     `Region` = SUBSTRING_INDEX(`Region`, ' ', -2) WHERE SUBSTRING_INDEX(`Region`, ' ', -1) REGEXP '^[[:digit:]]+$';
-- 
-- UPDATE `wrn.all.AdminInfo` 
-- SET 
--     `Region` = SUBSTRING_INDEX(`Region`, ' ', 2) WHERE SUBSTRING_INDEX(`Region`, ' ', -1) REGEXP '^[[:alpha:]]+$';
-- UPDATE `wrn.all.AdminInfo` 
-- SET 
--     `Region` = SUBSTRING_INDEX(`Region`, ' ', -1); 

ALTER TABLE `wrn.all.AdminInfo` 
DROP COLUMN `Region`;

UPDATE `wrn.all.AdminInfo` 
SET 
    `DOB` = format_date(`DOB`);
UPDATE `wrn.all.AdminInfo` 
SET 
    `State` = STATE(`PostalCode`);
UPDATE `wrn.all.AdminInfo` 
SET 
    `CertificationDate` = format_date(`CertificationDate`);  

ALTER TABLE `wrn.all.AdminInfo` 
ADD COLUMN `SAR` TEXT NULL AFTER `MY`;
UPDATE `wrn.all.AdminInfo` SET `SAR` = CONCAT(`Section`,'/',`Area`);
-- UPDATE `wrn.all.AdminInfo` SET `Region` = '' WHERE `Region` IN ('-1');
UPDATE `wrn.all.AdminInfo` SET `CertificationDesc` = 'Assistant Referee' WHERE `CertificationDesc` = 'Asst. Referee';
ALTER TABLE `wrn.all.AdminInfo` MODIFY COLUMN `Section` INT;

SELECT DISTINCT * FROM `wrn.all.AdminInfo` 
WHERE `Last_Name` = 'Kovar'
ORDER BY AdminID, `MY`, `SAR`, FIELD(`CertificationDesc`,'National Referee' , 'Advanced Referee',
        'Intermediate Referee', 'Regional Referee', '8U Official', 'Assistant Referee'), `CertificationDate` DESC;

    
/************************************

DROP TABLE IF EXISTS `wrn.all.AdminInfo`;

CREATE TABLE `wrn.all.AdminInfo` SELECT distinct `AdminID`, `MY`, `SAR`, `Section`, `Gender`, `DOB`, `CertificationDesc`, `CertificationDate` FROM (
SELECT *, 
        ROW_NUMBER() OVER (PARTITION BY `AdminID` ORDER BY CertificationDate DESC) as row_num
    FROM `wrn_AdminInfo`
) t
WHERE row_num = 1 AND (`CertificationDesc` LIKE '%Referee%' OR `CertificationDesc` LIKE '%Official%') 
ORDER BY `Section`, FIELD(`CertificationDesc`,'National Referee' , 'Advanced Referee',
        'Intermediate Referee', 'Regional Referee', '8U Official', 'Assistant Referee'), `SAR`, `CertificationDate` DESC;

*************************************/

-- SELECT Adult Female referees
SELECT DISTINCT * FROM `wrn.all.AdminInfo`
WHERE DOB < CURDATE() - INTERVAL 18 YEAR;

-- SELECT Youth Female referees
SELECT DISTINCT * 
FROM `wrn.all.AdminInfo` 
WHERE DOB > CURDATE() - INTERVAL 18 YEAR;

SELECT DISTINCT 
	`AdminID`, `MY`, `SAR` 
FROM `wrn.all.AdminInfo`
WHERE `Last_Name` = 'Kovar'
ORDER BY AdminID, `MY`;

       
