-- 1, 10, 11 composite for last two seasons

-- import AdminInfo

USE `ayso1ref_services`;

SET GLOBAL local_infile=1;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

SET @@session.sql_mode = '';    

SET SESSION sql_mode = REPLACE(REPLACE(REPLACE(@@sql_mode, 'STRICT_TRANS_TABLES', ''), 'NO_ZERO_DATE', ''), 'NO_ZERO_IN_DATE', '');

DROP TABLE IF EXISTS `11011.AdminInfo`;

CREATE TABLE `11011.AdminInfo` (
    ﻿Textbox7 TEXT,
    Textbox80 TEXT,
    Textbox9 TEXT,
    Textbox17 TEXT,
    Section TEXT,
    Area TEXT,
    Club_ID TEXT,
    Admin_ID TEXT,
    AdminID TEXT,
    AdminAltID TEXT,
    First_Name TEXT,
    Last_Name TEXT,
    DOB TEXT,
    Gender TEXT,
    Email TEXT,
    Address TEXT,
    City TEXT,
    PostalCode TEXT,
    LicenseLevel TEXT,
    Risk_Submit_Date TEXT,
    MY TEXT
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

LOAD DATA LOCAL INFILE '~/Soccer/_data/all.2026.AdminLicenseGrade.csv'
	INTO TABLE `11011.AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
UPDATE `11011.AdminInfo` 
SET 
    `MY` = 'MY2026' ; 

DROP TABLE IF EXISTS `tmp_AdminInfo`;

CREATE TEMPORARY TABLE `tmp_AdminInfo` (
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

LOAD DATA LOCAL INFILE '~/Soccer/_data/all.2025.AdminLicenseGrade.csv'
	INTO TABLE `tmp_AdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;
UPDATE `tmp_AdminInfo` SET `MY` = 'MY2025';    

INSERT INTO `11011.AdminInfo`
SELECT b.*
FROM `tmp_AdminInfo`   b
LEFT JOIN `11011.AdminInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL; 

-- Just need info
   
ALTER TABLE `11011.AdminInfo` 
DROP COLUMN `Admin_ID`,
DROP COLUMN `AdminAltID`,
DROP COLUMN `Textbox17`,
DROP COLUMN `Textbox9`,
DROP COLUMN `Textbox80`,
DROP COLUMN `﻿Textbox7`,
CHANGE COLUMN `Club_ID` `Region` TEXT NULL DEFAULT NULL,
DROP COLUMN `Address`,
DROP COLUMN `City`,
DROP COLUMN `PostalCode`,
CHANGE COLUMN `Risk_Submit_Date` `CertificationDate` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `LicenseLevel` `CertificationDesc` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `AdminID` `AdminID` VARCHAR(20) NULL DEFAULT NULL FIRST,
CHANGE COLUMN `MY` `MY` TEXT NULL DEFAULT NULL AFTER `AdminID`;

CREATE INDEX `idx_11011.AdminInfo_AdminID`  ON `11011.AdminInfo` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;
DELETE FROM `11011.AdminInfo` WHERE `AdminID` IS NULL;
DELETE FROM `11011.AdminInfo` WHERE `CertificationDesc` = '';
DELETE FROM `11011.AdminInfo` WHERE `Region` LIKE '%DO NOT USE%';
DELETE FROM `11011.AdminInfo` WHERE `Region` LIKE '%Test%';
DELETE FROM `11011.AdminInfo` WHERE `Region` LIKE '% MY%';

UPDATE `11011.AdminInfo` 
SET 
    `Section` = CAST(REGEXP_REPLACE(`Section`, '[^0-9]', '') AS UNSIGNED);
UPDATE `11011.AdminInfo` 
SET 
    `Area` = SUBSTRING_INDEX(`Area`, ' ', 2) WHERE `Area` LIKE '% MY%';
UPDATE `11011.AdminInfo` 
SET 
    `Area` = RIGHT(SUBSTRING_INDEX(SUBSTRING_INDEX(`Area`, ' ', 2), ' ', -1), 1);
UPDATE `11011.AdminInfo` 
SET 
    `Region` = `Area` WHERE `Region` LIKE '%Competitive%';
UPDATE `11011.AdminInfo` 
SET `Region` = REGEXP_REPLACE(`Region`, '[^0-9]', '');
UPDATE `11011.AdminInfo` 
SET 
    `DOB` = format_date(`DOB`);
UPDATE `11011.AdminInfo` 
SET 
    `CertificationDate` = format_date(`CertificationDate`);  
DELETE FROM `11011.AdminInfo` WHERE `Section` IN ('-1', '80', '90');
DELETE FROM `11011.AdminInfo` WHERE `Region` IN ('9695');
DELETE FROM `11011.AdminInfo` WHERE `Region` LIKE 'Archived';
UPDATE `11011.AdminInfo` SET `CertificationDesc` = TRIM(`CertificationDesc`);

UPDATE `11011.AdminInfo` 
SET 
    `Last_Name` = REPLACE(`Last_Name`, '-merged', '')
WHERE
    INSTR(`Last_Name`, '-merged') > 0;

UPDATE `11011.AdminInfo` SET `Region` = '' WHERE `Region` IN ('-1');
UPDATE `11011.AdminInfo` SET `CertificationDesc` = 'Assistant Referee' WHERE `CertificationDesc` = 'Asst. Referee';

ALTER TABLE `11011.AdminInfo` MODIFY COLUMN `Section` INT;
    
/* Leo Parker MY2021 */
DELETE FROM `11011.AdminInfo` 
WHERE
    `AdminId` = '97888-449491';
    
-- Just Referee certs

DELETE FROM `11011.AdminInfo` WHERE `CertificationDesc` IN ('National Coach',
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

DROP TABLE IF EXISTS `tmp_AdminInfo`;

CREATE TABLE `tmp_AdminInfo` SELECT * FROM
    `11011.AdminInfo`
--     WHERE `Section` IN (1, 10, 11)
	ORDER BY CAST(`Section` AS UNSIGNED) , `Area` , `Region`, `AdminID` , `MY` DESC , FIELD(`CertificationDesc`,
        'National Referee',
        'Advanced Referee',
        'Intermediate Referee',
        'Regional Referee',
        'Assistant Referee',
        '8U Official'), `CertificationDate` ASC, `Last_Name`;

ALTER TABLE `tmp_AdminInfo` 
ADD COLUMN `SAR` TEXT NULL AFTER `MY`;
UPDATE `tmp_AdminInfo` SET `SAR` = CONCAT(`Section`,'/',`Area`,'/',`Region`);
        
-- Create final AdminInfo table with highest certification

DROP TABLE IF EXISTS `11011.AdminInfo`;

UPDATE `tmp_AdminInfo` SET `Region` = '0' where `Region` = '';

CREATE TABLE `11011.AdminInfo` SELECT * FROM
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `Region`), @rank + 1, 1) `rank`,
            @id:=`AdminID` `id`
    FROM
        (SELECT 
        *
    FROM
        `tmp_AdminInfo`) ordered
    GROUP BY `AdminID` , `Region`
    ORDER BY FIELD(`CertificationDesc`, 'National Referee', 'National 2 Referee', 'Advanced Referee', 'Intermediate Referee', 'Regional Referee', 'Asst. Referee', '8U Official', '') , `CertificationDate` ASC) grouped
WHERE
    `rank` = 1
ORDER BY CAST(`Section` AS UNSIGNED), `Area`, CAST(`Region` AS UNSIGNED), `Last_Name`;
UPDATE `11011.AdminInfo` SET `Region` = '' where `Region` = 0;

ALTER TABLE `11011.AdminInfo` 
DROP COLUMN `rank`,
DROP COLUMN `id`;

SELECT * FROM `11011.AdminInfo`;

-- Get 1, 10, 11 AdminCredentials

DROP TABLE IF EXISTS `11011.AdminCredentials`;

CREATE TABLE `11011.AdminCredentials` (
    `Textbox80` TEXT,
	`Textbox81` TEXT,
	`Textbox82` TEXT,
    `Textbox128` TEXT,
	`Textbox158` TEXT,
	`Textbox163` TEXT,
	`Textbox168` TEXT,
    `CertificateName` TEXT,
    `MY` TEXT,
    `League` TEXT,
    `Club` TEXT,
    `ClubId` TEXT,
    `CORIRegDate1` TEXT,
    `AdminID` TEXT,
    `AYSOID` TEXT,
    `RegDate` TEXT,
    `First_Name` TEXT,
    `Last_Name` TEXT,
    `DOB` VARCHAR(20),
    `GenderCode` TEXT,
    `email` VARCHAR(60),
    `IDVerified1` TEXT,
    `IDVerifiedBY1` TEXT,
    `IDVerifiedDate1` TEXT,
    `RiskSubmitDate` TEXT,
    `RiskStatus` TEXT,
    `RiskExpireDate` TEXT,
    `cardPrinted` TEXT,
    `photoInDate` TEXT,
    `licLevel` TEXT,
    `licNum` TEXT,
    `LicObtainDate` TEXT,
    `refGrade1` TEXT,
    `refObtainDate1` TEXT,
    `refExpDate1` TEXT,
    `rosteredYN` TEXT,
    `ccInDate` TEXT,
    `ccVerified` TEXT,
    `ccVerifyBy` TEXT,
    `ccVerifyDate` TEXT,
    `ExpirationDateC` TEXT
)  ENGINE=INNODB DEFAULT CHARSET=utf8mb4;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1.2026.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `11011.AdminCredentials`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

DROP TABLE IF EXISTS `tmp_AdminCredentials`;

CREATE TEMPORARY TABLE `tmp_AdminCredentials` (
    `Textbox80` TEXT,
	`Textbox81` TEXT,
	`Textbox82` TEXT,
    `Textbox128` TEXT,
	`Textbox158` TEXT,
	`Textbox163` TEXT,
	`Textbox168` TEXT,
    `CertificateName` TEXT,
    `MY` TEXT,
    `League` TEXT,
    `Club` TEXT,
    `ClubId` TEXT,
    `CORIRegDate1` TEXT,
    `AdminID` TEXT,
    `AYSOID` TEXT,
    `RegDate` TEXT,
    `First_Name` TEXT,
    `Last_Name` VARCHAR(60),
    `DOB` VARCHAR(20),
    `GenderCode` TEXT,
    `email` VARCHAR(60),
    `IDVerified1` TEXT,
    `IDVerifiedBY1` TEXT,
    `IDVerifiedDate1` TEXT,
    `RiskSubmitDate` TEXT,
    `RiskStatus` TEXT,
    `RiskExpireDate` TEXT,
    `cardPrinted` TEXT,
    `photoInDate` TEXT,
    `licLevel` TEXT,
    `licNum` TEXT,
    `LicObtainDate` TEXT,
    `refGrade1` TEXT,
    `refObtainDate1` TEXT,
    `refExpDate1` TEXT,
    `rosteredYN` TEXT,
    `ccInDate` TEXT,
    `ccVerified` TEXT,
    `ccVerifyBy` TEXT,
    `ccVerifyDate` TEXT,
    `ExpirationDateC` TEXT
)  ENGINE=INNODB DEFAULT CHARSET=utf8mb4;    
  
LOAD DATA LOCAL INFILE '~/Soccer/_data/1.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentials`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;    

INSERT INTO `11011.AdminCredentials`
SELECT b.*
FROM `tmp_AdminCredentials`   b
LEFT JOIN `11011.AdminCredentials` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentials`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/70.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentials`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;    

INSERT INTO `11011.AdminCredentials`
SELECT b.*
FROM `tmp_AdminCredentials`   b
LEFT JOIN `11011.AdminCredentials` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentials`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/10.2026.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentials`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

INSERT INTO `11011.AdminCredentials`
SELECT b.*
FROM `tmp_AdminCredentials`   b
LEFT JOIN `11011.AdminCredentials` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentials`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/11.2026.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentials`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

INSERT INTO `11011.AdminCredentials`
SELECT b.*
FROM `tmp_AdminCredentials`   b
LEFT JOIN `11011.AdminCredentials` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentials`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/10.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentials`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
INSERT INTO `11011.AdminCredentials`
SELECT b.*
FROM `tmp_AdminCredentials`   b
LEFT JOIN `11011.AdminCredentials` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentials`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/11.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentials`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

INSERT INTO `11011.AdminCredentials`
SELECT b.*
FROM `tmp_AdminCredentials`   b
LEFT JOIN `11011.AdminCredentials` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

-- Cleanup `11011.AdminCredentials` 
   
DELETE FROM `11011.AdminCredentials` WHERE `CertificateName` IS NULL;

ALTER TABLE `11011.AdminCredentials` 
DROP COLUMN `Textbox168`,
DROP COLUMN `Textbox163`,
DROP COLUMN `Textbox158`,
DROP COLUMN `Textbox128`,
DROP COLUMN `Textbox82`,
DROP COLUMN `Textbox81`,
DROP COLUMN `Textbox80`,
DROP COLUMN `MY`,
DROP COLUMN `League`,
DROP COLUMN `Club`,
DROP COLUMN `AYSOID`,
DROP COLUMN `First_Name`,
DROP COLUMN `Last_Name`,
DROP COLUMN `DOB`,
DROP COLUMN `GenderCode`,
DROP COLUMN `email`,
DROP COLUMN `licLevel`,
DROP COLUMN `LicObtainDate`,
DROP COLUMN `refGrade1`,
DROP COLUMN `refObtainDate1`,
DROP COLUMN `refExpDate1`,
DROP COLUMN `rosteredYN`,
DROP COLUMN `ccInDate`,
DROP COLUMN `ccVerified`,
DROP COLUMN `ccVerifyBy`,
DROP COLUMN `ClubId`,
DROP COLUMN `CORIRegDate1`,
DROP COLUMN `RegDate`,
DROP COLUMN `IDVerified1`,
DROP COLUMN `IDVerifiedBY1`,
DROP COLUMN `IDVerifiedDate1`,
DROP COLUMN `RiskSubmitDate`,
DROP COLUMN `cardPrinted`,
DROP COLUMN `photoInDate`;

DELETE FROM `11011.AdminCredentials` 
WHERE
    `CertificateName` IN ('Instructor' , 'Management', 'CEUs');

UPDATE `11011.AdminCredentials` 
SET 
    `ccVerifyDate` = ''
WHERE
    `ccVerifyDate` IS NULL;

UPDATE `11011.AdminCredentials` 
SET 
    `RiskExpireDate` = ''
WHERE
    `RiskExpireDate` IS NULL;
    
UPDATE `11011.AdminCredentials` 
SET 
    `CertificateName` = REPLACE(`CertificateName`, ' Expire Date', '');
    
-- Build Composite table

DROP TABLE IF EXISTS `11011.CompositeCerts`;

CREATE TABLE `11011.CompositeCerts` SELECT * FROM `11011.AdminInfo`;

-- Add 'AYSOs Safe Haven'
DROP TABLE IF EXISTS `tmp`;

CREATE TABLE `tmp` SELECT t.*, format_date(s.`ccVerifyDate`) AS 'Safe_Haven_Date' FROM
    `11011.CompositeCerts` t
        LEFT JOIN
    `11011.AdminCredentials` s ON t.`AdminID` = s.`AdminID`
        AND `CertificateName` = 'AYSOs Safe Haven';
DROP TABLE IF EXISTS `11011.CompositeCerts`;
RENAME TABLE `tmp` TO `11011.CompositeCerts`;


--  Add `Concussion_Awareness_Date`
CREATE TABLE `tmp` SELECT t.*, format_date(s.`ccVerifyDate`) AS 'Concussion_Awareness_Date' FROM
    `11011.CompositeCerts` t
        LEFT JOIN
    `11011.AdminCredentials` s ON t.`AdminID` = s.`AdminID`
        AND `CertificateName` = 'Concussion Awareness';

DROP TABLE IF EXISTS `11011.CompositeCerts`;
RENAME TABLE `tmp` TO `11011.CompositeCerts`;

--  Add `Sudden_Cardiac_Arrest_Date`
CREATE TABLE `tmp` SELECT t.*, format_date(s.`ccVerifyDate`) AS 'Sudden_Cardiac_Arrest_Date' FROM
    `11011.CompositeCerts` t
        LEFT JOIN
    `11011.AdminCredentials` s ON t.`AdminID` = s.`AdminID`
        AND `CertificateName` = 'Sudden Cardiac Arrest';

DROP TABLE IF EXISTS `11011.CompositeCerts`;
RENAME TABLE `tmp` TO `11011.CompositeCerts`;

--  Add `LiveScan_Date`
CREATE TABLE `tmp` SELECT t.*, format_date(s.`ccVerifyDate`) AS 'LiveScan_Date' FROM
    `11011.CompositeCerts` t
        LEFT JOIN
    `11011.AdminCredentials` s ON t.`AdminID` = s.`AdminID`
        AND `CertificateName` = 'CA Mandated Fingerprinting';

DROP TABLE IF EXISTS `11011.CompositeCerts`;
RENAME TABLE `tmp` TO `11011.CompositeCerts`;

--  Add `SafeSport_Date` and `SafeSport_Expire_Date`
CREATE TABLE `tmp` SELECT t.*,
    format_date(s.`ccVerifyDate`) AS 'SafeSport_Date',
    format_date(s.`ExpirationDateC`) AS 'SafeSport_Expire_Date' FROM
    `11011.CompositeCerts` t
        LEFT JOIN
    `11011.AdminCredentials` s ON t.`AdminID` = s.`AdminID`
        AND `CertificateName` = 'SafeSport';

DROP TABLE IF EXISTS `11011.CompositeCerts`;
RENAME TABLE `tmp` TO `11011.CompositeCerts`;

--  Add `Risk_Status` and `Risk_Expire_Date`
CREATE TABLE `tmp` SELECT t.*,
    s.`RiskStatus` AS 'Risk_Status',
    format_date(s.`RiskExpireDate`) AS 'Risk_Expire_Date' FROM
    `11011.CompositeCerts` t
        LEFT JOIN
    `11011.AdminCredentials` s ON t.`AdminID` = s.`AdminID`
        AND `CertificateName` = 'SafeSport';

DROP TABLE IF EXISTS `11011.CompositeCerts`;
RENAME TABLE `tmp` TO `11011.CompositeCerts`;

UPDATE `11011.CompositeCerts` SET `Risk_Status` = '' WHERE `Risk_Status` IS NULL;

-- Add summary Health & Safety status

DROP TABLE IF EXISTS `tmp`;

CREATE TABLE `tmp` SELECT DISTINCT *,
    HEALTHSAFETYCOMPLETE(`Safe_Haven_Date`,
            `Concussion_Awareness_Date`,
            `Sudden_Cardiac_Arrest_Date`,
            `SafeSport_Date`,
            `Risk_Status`) AS 'Health & Safety' FROM
    `11011.CompositeCerts`
WHERE
    `MY` >= 'MY2021'
    AND `Section` IN (1, 10, 11)
ORDER BY `Section` , `Area` , `Region` , 'Last_Name';

DROP TABLE IF EXISTS `11011.CompositeCerts`;
RENAME TABLE `tmp` TO `11011.CompositeCerts`;

-- Show the results

SELECT * FROM `11011.CompositeCerts` ;
SELECT * FROM `11011.CompositeCerts` WHERE `Section` = 1;
SELECT * FROM `11011.CompositeCerts` WHERE `Section` = 10;
SELECT * FROM `11011.CompositeCerts` WHERE `Section` = 11;

