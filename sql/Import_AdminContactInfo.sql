USE `ayso1ref_services`;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `tmp.UniqueAdminSeasonalYear`;

CREATE TEMPORARY  TABLE `tmp.UniqueAdminSeasonalYear` (
	`﻿TeamRoleCode2` text,
	`LastName` text,
	`MiddleInitial` text,
	`Email1` text,
	`address1` text,
	`City1` text,
	`StateCode` text,
	`ZipCode` text,
	`photoInDate2` text,
	`ccInDate2` text,
	`CellPhone` text,
	`DOB` text,
	`IDNUM` text,
    `Area` text,
    `MY` text,
    `Latest` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

LOAD DATA LOCAL INFILE '~/Soccer/_data/UniqueAdmin.csv'
	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1C.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
-- 
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1D.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
--     
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1F.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
--     
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1G.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
-- 
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1H.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
-- 
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1N.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
-- 
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1P.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
-- 
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1R.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
-- 
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1S.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  
-- 
-- LOAD DATA LOCAL INFILE '~/Soccer/_data/1U.UniqueAdminSeasonalYear.csv'
-- 	INTO TABLE `tmp.UniqueAdminSeasonalYear`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY '"'  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;  

ALTER TABLE `tmp.UniqueAdminSeasonalYear` 
DROP COLUMN `MiddleInitial`,
CHANGE COLUMN `﻿TeamRoleCode2` `First_Name` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `LastName` `Last_Name` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `Email1` `Email` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `address1` `Address` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `City1` `City` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `StateCode` `State` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `photoInDate2` `Home_Phone` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `ccInDate2` `Work_Phone` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `CellPhone` `Cell_Phone` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `IDNUM` `AdminID` VARCHAR(20) NULL DEFAULT NULL FIRST;


DELETE FROM `tmp.UniqueAdminSeasonalYear` WHERE `AdminID` IS NULL;

UPDATE `tmp.UniqueAdminSeasonalYear` SET `Latest` = REPLACE(`Latest`,'\r', '');
DELETE FROM `tmp.UniqueAdminSeasonalYear` WHERE `Latest` = 'FALSE';


SELECT * From `tmp.UniqueAdminSeasonalYear`;

ALTER TABLE `tmp.UniqueAdminSeasonalYear` 
DROP COLUMN `Latest`;

DROP TABLE IF EXISTS `1.AdminContactInfo`;

CREATE TABLE `1.AdminContactInfo` SELECT DISTINCT * FROM
    `tmp.UniqueAdminSeasonalYear`
ORDER BY `AdminID`;

CREATE INDEX `idx_1.AdminContactInfo`  ON `1.AdminContactInfo` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

UPDATE `1.AdminContactInfo` 
SET 
    `DOB` = format_date(`DOB`);

UPDATE `1.AdminContactInfo` 
SET 
    `Last_Name` = REPLACE(`Last_Name`, '-merged', '')
WHERE
    INSTR(`Last_Name`, '-merged') > 0;
    
UPDATE `1.AdminContactInfo` 
SET 
    Email = LOWER(Email);    


DROP TABLE IF EXISTS `crs_admin_contact_info`;

CREATE TABLE `crs_admin_contact_info` SELECT DISTINCT * FROM
    `1.AdminContactInfo`
ORDER BY `AdminID`;

SELECT 
    *
FROM
    `1.AdminContactInfo`;    
 
