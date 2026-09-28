USE `ayso1ref_services`;

SET GLOBAL local_infile=1;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

-- Import data
DROP TABLE IF EXISTS `1.VolunteerInfo`;

CREATE TABLE `1.VolunteerInfo` (
	`FirstName` text,
	`LastName` text,
	`MiddleInitial` text,
	`Email1` text,
	`address1` text,
	`City1` text,
	`StateCode` text,
	`ZipCode` text,
	`photoInDate2` text,
	`ccInDate2` text,
	`cellPhone` text,
	`DOB` text,
	`AdminId` VARCHAR(20)
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1B.UniqueAdminSeasonalYear.csv'
	INTO TABLE `1.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

DROP TABLE IF EXISTS `tmp.VolunteerInfo`;

CREATE TEMPORARY TABLE `tmp.VolunteerInfo` (
	`First` text,
	`LastName` text,
	`MiddleInitial` text,
	`Email1` text,
	`address1` text,
	`City1` text,
	`StateCode` text,
	`ZipCode` text,
	`photoInDate2` text,
	`ccInDate2` text,
	`cellPhone` text,
	`DOB` text,
	`AdminId` VARCHAR(20)
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1C.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1D.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1F.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1G.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1H.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1N.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1P.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1R.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1S.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp.VolunteerInfo`;

LOAD DATA LOCAL INFILE '~/Soccer/_data/1U.UniqueAdminSeasonalYear.csv'
	INTO TABLE `tmp.VolunteerInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;

INSERT INTO `1.VolunteerInfo`
SELECT b.*
FROM `tmp.VolunteerInfo`   b
LEFT JOIN `1.VolunteerInfo` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

CREATE INDEX `idx_1.VolunteerInfo_AdminID`  ON `1.VolunteerInfo` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

-- Modify columns    
ALTER TABLE `1.VolunteerInfo` 
DROP COLUMN `MiddleInitial`,
DROP COLUMN `photoInDate2`,
DROP COLUMN `ccInDate2`,
CHANGE COLUMN `AdminID` `AdminID` VARCHAR(20) NULL DEFAULT NULL FIRST,
CHANGE COLUMN `Email1` `Email` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `address1` `Address` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `City1` `City` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `StateCode` `State` TEXT NULL DEFAULT NULL;

UPDATE `1.VolunteerInfo` 
SET `AdminID` = REPLACE(`AdminID`, '\r', '')
WHERE `AdminID` LIKE '%\r';

UPDATE `1.VolunteerInfo`  
SET `DOB` = format_date(`DOB`);

SELECT 
   *
FROM
    `1.VolunteerInfo`;

            
