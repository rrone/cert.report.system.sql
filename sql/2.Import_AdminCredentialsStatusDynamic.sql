USE `ayso1ref_services`;

SET GLOBAL local_infile=1;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `AdminCredentialsStatusDynamic`;

CREATE TABLE `AdminCredentialsStatusDynamic` (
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

/* Section 1 data */

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2026.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

DROP TABLE IF EXISTS `tmp_AdminCredentialsStatusDynamic`;

CREATE TEMPORARY TABLE `tmp_AdminCredentialsStatusDynamic` (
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
  
-- LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/70.2026.AdminCredentialsStatusDynamic.csv'
-- 	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
-- 	FIELDS TERMINATED BY ','   
-- 	ENCLOSED BY ''  
-- 	LINES TERMINATED BY '\n'
-- 	IGNORE 1 ROWS;    

-- INSERT INTO `AdminCredentialsStatusDynamic`
-- SELECT b.*
-- FROM `tmp_AdminCredentialsStatusDynamic`   b
-- LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
-- WHERE a.`AdminID` IS NULL;

-- TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;    

INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/70.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;    

INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2024.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID`  IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/70.2024.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
        
INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2023.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/70.2023.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2022.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/70.2022.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

TRUNCATE TABLE `tmp_AdminCredentialsStatusDynamic`;

LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2021.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

INSERT INTO `AdminCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_AdminCredentialsStatusDynamic`   b
LEFT JOIN `AdminCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID`IS NULL;

/* obsolete Section 1 data */

/*    
LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2020.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
   
LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2019.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2018.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
    
LOAD DATA LOCAL INFILE '/Users/rickr/Soccer/_data/1.2017.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `AdminCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  
*/

ALTER TABLE `AdminCredentialsStatusDynamic` 
DROP COLUMN `Textbox168`,
DROP COLUMN `Textbox163`,
DROP COLUMN `Textbox158`,
DROP COLUMN `Textbox128`,
DROP COLUMN `Textbox82`,
DROP COLUMN `Textbox81`,
DROP COLUMN `Textbox80`,
DROP COLUMN `ClubId`,
DROP COLUMN `CORIRegDate1`,
DROP COLUMN `RegDate`,
DROP COLUMN `IDVerified1`,
DROP COLUMN `IDVerifiedBY1`,
DROP COLUMN `IDVerifiedDate1`,
DROP COLUMN `RiskSubmitDate`,
DROP COLUMN `cardPrinted`,
DROP COLUMN `photoInDate`;

UPDATE `AdminCredentialsStatusDynamic` SET `MY` = RIGHT(`MY`,6);

DELETE FROM `AdminCredentialsStatusDynamic` WHERE `League` IS NULL;
DELETE FROM `AdminCredentialsStatusDynamic` WHERE ExtractNumber(`League`) = -1;

-- /* Rich Fichtelman duplicate registration */
-- DELETE FROM `AdminCredentialsStatusDynamic` WHERE `AdminID` IN ('55599-730572');

-- /* Michael Wolff move registration in MY2024 */
-- DELETE FROM `AdminCredentialsStatusDynamic` WHERE `AdminID`='46043-407670' AND `League`='Area 1D';

-- /* James Lacey duplicate registration */
-- UPDATE `AdminCredentialsStatusDynamic` SET `AdminID` = '56536-451818' WHERE `AdminID` IN ('11602-268939');

-- /* Greg Olson duplicate registration */
-- UPDATE `AdminCredentialsStatusDynamic` SET `AdminID` = '16220-331952' WHERE `AdminID` IN ('25501-727637');

-- /* Dave Story 1/P/20 */
-- UPDATE `AdminCredentialsStatusDynamic` SET `AYSOID` = '58019756' WHERE `AdminID` IN ('11142-092128');
-- UPDATE `AdminCredentialsStatusDynamic` SET `AdminID` = '11142-092128' WHERE `AdminID` IN ('42518-133787');

-- /* Nichole Wade 1/P/1031 */
-- UPDATE `AdminCredentialsStatusDynamic` SET `AdminID` = '14448-208552' WHERE `AdminID` IN ('85599-760850');

-- /* Yui-Bin Chen registration in Region 779 */
-- DELETE FROM `AdminCredentialsStatusDynamic` WHERE `AdminID` = '82221-973180' AND `Club` LIKE '%779';

-- /* Steve D'Amico duplicate registration 1/C/214 */
-- UPDATE `AdminCredentialsStatusDynamic` SET `AdminID` = '82957-613119' WHERE `AdminID` IN ('56268-618067');

-- /* Luis Alonso Torres registration in Region before 18 */
-- UPDATE `AdminCredentialsStatusDynamic` SET `AdminID` = '11115-271481' WHERE `AdminID` IN ('56622-357182');

-- /* Wayne Wilson MY2020 moved to Section 9 */
-- DELETE FROM `AdminCredentialsStatusDynamic` WHERE `AdminId` = '15122-980477';

-- /* Leo Parker */
DELETE FROM `AdminCredentialsStatusDynamic` WHERE `AdminId` = '97888-449491';

UPDATE `AdminCredentialsStatusDynamic` 
SET 
    `Last_Name` = REPLACE(`Last_Name`, '-merged', '')
WHERE
    INSTR(`Last_Name`, '-merged') > 0;
    
UPDATE `AdminCredentialsStatusDynamic` 
SET 
    `CertificateName` = REPLACE(`CertificateName`, ' Expire Date', '');
    
DROP TABLE IF EXISTS `1.AdminCredentialsStatusDynamic`;

CREATE TABLE `1.AdminCredentialsStatusDynamic` (
  `AdminID` VARCHAR(20),
  `AYSOID` VARCHAR(20),
  `MY` text,
  `CertificationDesc` text,
  `CertificationDate` text,
  `Section` text,
  `Area` text,
  `Region` text,
  `First_Name` text,
  `Last_Name` text,
  `DOB` VARCHAR(20),
  `Gender` text,
  `email` VARCHAR(60),
  `RiskStatus` text,
  `RiskExpireDate` text,
  `SafeSportExpireDate` TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE INDEX `idx_AdminCredentialsStatusDynamic_AYSOID_AdminID`  ON `1.AdminCredentialsStatusDynamic` (AYSOID, AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

INSERT INTO `1.AdminCredentialsStatusDynamic` (SELECT
  `AdminID`,
  `AYSOID`,
  `MY`,
  `CertificateName` AS `CertificationDesc`,
  `ccVerifyDate` AS `CertificationDate`,
  ExtractNumber(`League`) AS `Section`,
  RIGHT(`League`, 1) AS `Area`,
  ExtractNumber(`Club`) AS `Region`,
  `First_Name`,
  `Last_Name`,
  format_date(`DOB`) AS `DOB`,
  `GenderCode`,
  `email`,
  `RiskStatus`,
  `RiskExpireDate`,
  '' AS `SafeSportExpireDate`
FROM 
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `CertificateName`,`Club`), @rank + 1, 1) `rank`,
            @id:=CONCAT(`AdminID`, `CertificateName`,`Club`)
    FROM
        (SELECT 
        *
    FROM
        `AdminCredentialsStatusDynamic`
	WHERE `CertificateName` IN ('AYSOs Safe Haven') 
    AND NOT `ccVerifyDate` = ''
    ORDER BY `AdminID`) ordered
    GROUP BY `AdminID`,`Club`, `MY`) grouped
WHERE
    `rank` = 1	
ORDER BY `Area` , `Club` , `Last_Name`);

INSERT INTO `1.AdminCredentialsStatusDynamic` (SELECT
  `AdminID`,
  `AYSOID`,
  `MY`,
  `CertificateName` AS `CertificationDesc`,
  `ccVerifyDate` AS `CertificationDate`,
  ExtractNumber(`League`) AS `Section`,
  RIGHT(`League`, 1) AS `Area`,
  ExtractNumber(`Club`) AS `Region`,
  `First_Name`,
  `Last_Name`,
  format_date(`DOB`) AS `DOB`,
  `GenderCode`,
  `email`,
  `RiskStatus`,
  `RiskExpireDate`,
  '' AS `SafeSportExpireDate`
FROM 
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `CertificateName`,`Club`), @rank + 1, 1) `rank`,
            @id:=CONCAT(`AdminID`, `CertificateName`,`Club`)
    FROM
        (SELECT 
        *
    FROM
        `AdminCredentialsStatusDynamic`
	WHERE `CertificateName` IN ('Concussion Awareness') 
    AND NOT `ccVerifyDate` = ''
    ORDER BY `AdminID`) ordered
    GROUP BY `AdminID`, `Club`, `MY`) grouped
WHERE
    `rank` = 1	
ORDER BY `Area` , `Club` , `Last_Name`);

INSERT INTO `1.AdminCredentialsStatusDynamic` (SELECT
  `AdminID`,
  `AYSOID`,
  `MY`,
  `CertificateName` AS `CertificationDesc`,
  `ccVerifyDate` AS `CertificationDate`,
  ExtractNumber(`League`) AS `Section`,
  RIGHT(`League`, 1) AS `Area`,
  ExtractNumber(`Club`) AS `Region`,
  `First_Name`,
  `Last_Name`,
  format_date(`DOB`) AS `DOB`,
  `GenderCode`,
  `email`,
  `RiskStatus`,
  `RiskExpireDate`,
  '' AS `SafeSportExpireDate`
FROM 
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `CertificateName`,`Club`), @rank + 1, 1) `rank`,
            @id:=CONCAT(`AdminID`, `CertificateName`,`Club`)
    FROM
        (SELECT 
        *
    FROM
        `AdminCredentialsStatusDynamic`
	WHERE `CertificateName` IN ('Sudden Cardiac Arrest') 
    AND NOT `ccVerifyDate` = ''
    ORDER BY `AdminID`) ordered
    GROUP BY `AdminID`, `Club`, `MY`) grouped
WHERE
     `rank` = 1	
ORDER BY `Area` , `Club` , `Last_Name`);

INSERT INTO `1.AdminCredentialsStatusDynamic` (SELECT
  `AdminID`,
  `AYSOID`,
  `MY`,
  `CertificateName` AS `CertificationDesc`,
  `ccVerifyDate` AS `CertificationDate`,
  ExtractNumber(`League`) AS `Section`,
  RIGHT(`League`, 1) AS `Area`,
  ExtractNumber(`Club`) AS `Region`,
  `First_Name`,
  `Last_Name`,
  format_date(`DOB`) AS `DOB`,
  `GenderCode`,
  `email`,
  `RiskStatus`,
  `RiskExpireDate`,
  format_date(`ExpirationDateC`) AS `SafeSportExpireDate`
FROM 
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `CertificateName`,`Club`), @rank + 1, 1) `rank`,
            @id:=CONCAT(`AdminID`, `CertificateName`,`Club`)
    FROM
        (SELECT 
        *
    FROM
        `AdminCredentialsStatusDynamic`
	WHERE `CertificateName` IN ('SafeSport') 
    AND NOT `ccVerifyDate` = ''
    ORDER BY `AdminID`) ordered
    GROUP BY `AdminID`, `Club`, `MY`) grouped
WHERE
	`rank` = 1	
ORDER BY `Area` , `Club` , `Last_Name`);

INSERT INTO `1.AdminCredentialsStatusDynamic` (SELECT
  `AdminID`,
  `AYSOID`,
  `MY`,
  `CertificateName` AS `CertificationDesc`,
  `ccVerifyDate` AS `CertificationDate`,
  ExtractNumber(`League`) AS `Section`,
  RIGHT(`League`, 1) AS `Area`,
  ExtractNumber(`Club`) AS `Region`,
  `First_Name`,
  `Last_Name`,
  format_date(`DOB`) AS `DOB`,
  `GenderCode`,
  `email`,
  `RiskStatus`,
  `RiskExpireDate`,
  '' AS `SafeSportExpireDate`
FROM 
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `CertificateName`,`Club`), @rank + 1, 1) `rank`,
            @id:=CONCAT(`AdminID`, `CertificateName`,`Club`)
    FROM
        (SELECT 
        *
    FROM
        `AdminCredentialsStatusDynamic`
	WHERE `CertificateName` IN ('CA Mandated Fingerprinting') 
    AND NOT `ccVerifyDate` = ''
    ORDER BY `AdminID`) ordered
    GROUP BY `AdminID`, `Club`, `MY`) grouped
WHERE
    `rank` = 1	
ORDER BY `Area` , `Club` , `Last_Name`);
 
UPDATE `1.AdminCredentialsStatusDynamic` c SET `CertificationDate` = str_to_date(`CertificationDate`, '%m/%d/%Y');
UPDATE `1.AdminCredentialsStatusDynamic` c SET `RiskExpireDate` = str_to_date(`RiskExpireDate`, '%m/%d/%Y') WHERE `RiskExpireDate` <> '';

DROP TABLE IF EXISTS `tmp_dup_AdminCredentialsStatusDynamic`;

CREATE TEMPORARY TABLE `tmp_dup_AdminCredentialsStatusDynamic` SELECT `AdminID` FROM
    (SELECT 
        *,
            @rank:=IF(@id = `AYSOID`, @rank + 1, 1),
            @id:=`AYSOID`
    FROM
        (SELECT 
        *
    FROM
        `1.AdminCredentialsStatusDynamic`
    ORDER BY `MY` DESC) ordered
    GROUP BY `AYSOID`) grouped
WHERE
    @rank = 1 AND `AYSOID` <> '';
    
CREATE INDEX `idx_tmp_dup_AdminCredentialsStatusDynamic`  ON `tmp_dup_AdminCredentialsStatusDynamic` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DELETE FROM `1.AdminCredentialsStatusDynamic` 
WHERE
    `AYSOID` <> ''
    AND `AdminID` NOT IN (SELECT 
        `AdminID`
    FROM
        `tmp_dup_AdminCredentialsStatusDynamic`);   

DROP TABLE IF EXISTS `tmp_AdminCredentialsStatusDynamic`;

CREATE TABLE `tmp_AdminCredentialsStatusDynamic` SELECT `AdminID`,
    `AYSOID`,
    `MY`,
    `CertificationDesc`,
    `CertificationDate`,
    `Section`,
    `Area`,
    `Region`,
    `First_Name`,
    `Last_Name`,
    `DOB`,
    `Gender`,
    `email`,
    `RiskStatus`,
    `RiskExpireDate`,
    `SafeSportExpireDate`
    FROM
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `CertificationDesc`,`Region`), @rank + 1, 1) `rank`,
            @id:=CONCAT(`AdminID`, `CertificationDesc`,`Region`)
    FROM
        (SELECT 
        *
    FROM
        `1.AdminCredentialsStatusDynamic`
    ORDER BY `AYSOID` , `MY` DESC, `Region` DESC) ordered
    GROUP BY `AdminID` , `CertificationDesc`, `Region`) grouped
WHERE
    `rank` = 1
ORDER BY CAST(`Section` AS UNSIGNED), `Area` , CAST(`Region` AS UNSIGNED), `Last_Name`;

DROP TABLE IF EXISTS `1.AdminCredentialsStatusDynamic`;

ALTER TABLE `tmp_AdminCredentialsStatusDynamic` 
RENAME TO  `1.AdminCredentialsStatusDynamic`;

SELECT 
    *
FROM
    `1.AdminCredentialsStatusDynamic`;
  
