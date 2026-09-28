USE `ayso1ref_services`;

SET GLOBAL local_infile=1;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

/* CoachMgmtAdminInfo */

DROP TABLE IF EXISTS `1.CoachMgmtAdminInfo`;

CREATE TABLE `1.CoachMgmtAdminInfo` (
  `﻿Textbox7` text,
  `Textbox80` text,
  `Textbox9` text,
  `Textbox17` text,
  `Section` text,
  `Area` text,
  `Club_ID` text,
  `Admin_ID` text,
  `AdminID` VARCHAR(20),
  `AdminAltID` VARCHAR(20),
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
	INTO TABLE `1.CoachMgmtAdminInfo`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY '"'  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

UPDATE `1.CoachMgmtAdminInfo` SET `MY` = 'MY2025';   

ALTER TABLE `1.CoachMgmtAdminInfo` 
DROP COLUMN `Admin_ID`,
DROP COLUMN `AdminAltID`,
DROP COLUMN `Textbox17`,
DROP COLUMN `Textbox9`,
DROP COLUMN `Textbox80`,
DROP COLUMN `﻿Textbox7`,
CHANGE COLUMN `Club_ID` `Region` TEXT NULL DEFAULT NULL,
ADD COLUMN `State` TEXT NULL AFTER `City`,
CHANGE COLUMN `Risk_Submit_Date` `CertificationDate` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `LicenseLevel` `CertificationDesc` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `First_Name` `FirstName` TEXT NULL DEFAULT NULL ,
CHANGE COLUMN `Last_Name` `LastName` TEXT NULL DEFAULT NULL,
CHANGE COLUMN `AdminID` `AdminID` VARCHAR(20) NULL DEFAULT NULL FIRST;

CREATE INDEX `idx_1.CoachMgmtAdminInfo`  ON `1.CoachMgmtAdminInfo` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DELETE FROM
    `1.CoachMgmtAdminInfo`
    WHERE `CertificationDesc` LIKE ('%Referee%') OR
		`CertificationDesc` LIKE ('%Official%')
ORDER BY `AdminID`, `MY`;

UPDATE `1.CoachMgmtAdminInfo` 
SET 
    `Section` = EXTRACTNUMBER(`Section`),
    `Area` = RIGHT(SUBSTRING_INDEX(SUBSTRING_INDEX(`Area`, ' ', 2), ' ', -1), 1),
    `Region` = EXTRACTNUMBER(SUBSTRING_INDEX(SUBSTRING_INDEX(`Region`, ' ', 2), ' ', -1)),
    `DOB` = format_date(`DOB`),
    `State` = STATE(`PostalCode`),
    `CertificationDate` = format_date(`CertificationDate`);  

DELETE FROM `1.CoachMgmtAdminInfo` WHERE NOT `Section` IN (1, 70);

DELETE FROM `1.CoachMgmtAdminInfo` WHERE `Region` IN (9695);

DELETE FROM `1.CoachMgmtAdminInfo` WHERE `Region` = '';

DELETE FROM `1.CoachMgmtAdminInfo` WHERE `Region` LIKE 'Archived';

ALTER TABLE `1.CoachMgmtAdminInfo` 
CHANGE COLUMN `MY` `MY` TEXT NULL DEFAULT NULL AFTER `AdminID`;

UPDATE `1.CoachMgmtAdminInfo` SET `Region` = '' WHERE `Region` IN (-1);

UPDATE `1.CoachMgmtAdminInfo` 
SET 
    `LastName` = REPLACE(`LastName`, '-merged', '')
WHERE
    INSTR(`LastName`, '-merged') > 0;

DROP TABLE IF EXISTS `tmp_CoachMgmtAdminInfo`;

CREATE TEMPORARY TABLE `tmp_CoachMgmtAdminInfo` 
SELECT 
	`AdminID`,`MY`,`Section`, `Area`, `Region`, `FirstName`, `LastName`, `Gender`, `Email`, `Address`, `City`, `State`, `PostalCode`, `CertificationDesc`, `CertificationDate`
FROM
    (SELECT 
        *,
         @rank:=IF(@id = `AdminID` AND `MY` < @my, @rank + 1, 1) `rank`,
            @id:=`AdminID`,
            @my:=`MY`
    FROM (SELECT * FROM
        `1.CoachMgmtAdminInfo` 
    ORDER BY `AdminID`, `MY` DESC, FIELD(`CertificationDesc`,'National Coach','Advanced (19U) Coach','Intermediate (14U) Coach','12U Coach','10U Coach','8U Coach','8U Soccer Adventure','6U Coach','6U Soccer Exploration','Playground/Schoolyard Activity Leader','Kickstart Soccer')) selected 
    GROUP BY `AdminID`) grouped
WHERE @rank = 1;

DROP TABLE IF EXISTS `1.CoachMgmtAdminInfo`;

ALTER TABLE `tmp_CoachMgmtAdminInfo` 
RENAME TO  `1.CoachMgmtAdminInfo`;

-- SELECT * FROM `1.CoachMgmtAdminInfo`;

/* CoachMgmtCredentialsStatusDynamic */

DROP TABLE IF EXISTS `1.CoachMgmtCredentialsStatusDynamic`;

CREATE TABLE `1.CoachMgmtCredentialsStatusDynamic` (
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
    `AdminID` VARCHAR(20),
    `AYSOID` VARCHAR(20),
    `RegDate` TEXT,
    `FirstName` TEXT,
    `LastName` VARCHAR(60),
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
    `CertificateDate` TEXT,
    `ExpirationDateC` TEXT
)  ENGINE=INNODB DEFAULT CHARSET=utf8mb4;

/* Section 1 data */

LOAD DATA LOCAL INFILE '~/Soccer/_data/1.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `1.CoachMgmtCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

DROP TABLE IF EXISTS `tmp_CoachMgmtCredentialsStatusDynamic`;

CREATE TEMPORARY TABLE `tmp_CoachMgmtCredentialsStatusDynamic` (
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
    `AdminID` VARCHAR(20),
    `AYSOID` VARCHAR(20),
    `RegDate` TEXT,
    `FirstName` TEXT,
    `LastName` VARCHAR(60),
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
    `CertificateDate` TEXT,
    `ExpirationDateC` TEXT
)  ENGINE=INNODB DEFAULT CHARSET=utf8mb4;

/* Section 1 data */

LOAD DATA LOCAL INFILE '~/Soccer/_data/70.2025.AdminCredentialsStatusDynamic.csv'
	INTO TABLE `tmp_CoachMgmtCredentialsStatusDynamic`   
	FIELDS TERMINATED BY ','   
	ENCLOSED BY ''  
	LINES TERMINATED BY '\n'
	IGNORE 1 ROWS;  

INSERT INTO `1.CoachMgmtCredentialsStatusDynamic`
SELECT b.*
FROM `tmp_CoachMgmtCredentialsStatusDynamic` b
LEFT JOIN `1.CoachMgmtCredentialsStatusDynamic` a ON b.`AdminID` = a.`AdminID`
WHERE a.`AdminID` IS NULL;

ALTER TABLE `1.CoachMgmtCredentialsStatusDynamic` 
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
	DROP COLUMN `ClubId`,
	DROP COLUMN `CORIRegDate1`,
	DROP COLUMN `AYSOID`,
	DROP COLUMN `RegDate`,
	DROP COLUMN `FirstName`,
	DROP COLUMN `LastName`,
	DROP COLUMN `DOB`,
	DROP COLUMN `GenderCode`,
	DROP COLUMN `email`,
	DROP COLUMN `IDVerified1`,
	DROP COLUMN `IDVerifiedBY1`,
	DROP COLUMN `IDVerifiedDate1`,
	DROP COLUMN `cardPrinted`,
	DROP COLUMN `photoInDate`,
	DROP COLUMN `licLevel`,
	DROP COLUMN `licNum`,
	DROP COLUMN `LicObtainDate`,
	DROP COLUMN `refGrade1`,
	DROP COLUMN `refObtainDate1`,
	DROP COLUMN `refExpDate1`,
	DROP COLUMN `rosteredYN`,
	DROP COLUMN `ccInDate`,
	DROP COLUMN `ccVerified`,
	DROP COLUMN `ccVerifyBy`;

ALTER TABLE `1.CoachMgmtCredentialsStatusDynamic` 
	CHANGE COLUMN `AdminID` `AdminID` VARCHAR(20) NULL DEFAULT NULL FIRST,
	CHANGE COLUMN `CertificateDate` `CertificateDate` TEXT NULL DEFAULT NULL AFTER `CertificateName`,
    CHANGE COLUMN `ExpirationDateC` `SafeSportExpireDate` TEXT NULL DEFAULT NULL;
    
DELETE FROM  `1.CoachMgmtCredentialsStatusDynamic` 
WHERE `CertificateDate` = '';

DELETE FROM  `1.CoachMgmtCredentialsStatusDynamic` 
WHERE `AdminID`IS NULL;

UPDATE `1.CoachMgmtCredentialsStatusDynamic` 
SET 
    `CertificateName` = REPLACE(`CertificateName`, ' Expire Date', ''),
    `RiskSubmitDate` = format_date(`RiskSubmitDate`),
    `RiskExpireDate` = format_date(`RiskExpireDate`);
    
-- SELECT * FROM `tmp_CoachMgmtCredentialsStatusDynamic`;

DROP TABLE IF EXISTS `tmp_sh_cert`;
CREATE TEMPORARY TABLE `tmp_sh_cert` SELECT DISTINCT `AdminID`, `CertificateName`, `CertificateDate` FROM
    `1.CoachMgmtCredentialsStatusDynamic`
WHERE
    `1.CoachMgmtCredentialsStatusDynamic`.`CertificateName` LIKE '%Safe Haven';
CREATE INDEX `idx_tmp_sh_cert_AdminID`  ON `tmp_sh_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_cdc_cert`;
CREATE TEMPORARY TABLE `tmp_cdc_cert` SELECT DISTINCT `AdminID`, `CertificateName`, `CertificateDate` FROM
    `1.CoachMgmtCredentialsStatusDynamic`
WHERE
    `1.CoachMgmtCredentialsStatusDynamic`.`CertificateName` LIKE '%Concussion Awareness';
CREATE INDEX `idx_tmp_sh_cert_AdminID`  ON `tmp_cdc_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TEMPORARY TABLE IF EXISTS `tmp_sca_cert`;
CREATE TEMPORARY TABLE `tmp_sca_cert` SELECT DISTINCT `AdminID`, `CertificateName`, `CertificateDate` FROM
    `1.CoachMgmtCredentialsStatusDynamic`
WHERE
    `1.CoachMgmtCredentialsStatusDynamic`.`CertificateName` LIKE '%Cardiac%';
CREATE INDEX `idx_tmp_sca_cert_AdminID`  ON `tmp_sca_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_ss_cert`;
CREATE TEMPORARY TABLE `tmp_ss_cert` SELECT DISTINCT `AdminID`, `CertificateName`, `CertificateDate`, `SafeSportExpireDate` FROM
    `1.CoachMgmtCredentialsStatusDynamic`
WHERE
    `1.CoachMgmtCredentialsStatusDynamic`.`CertificateName` LIKE '%SafeSport%';
CREATE INDEX `idx_tmp_ss_cert_AdminID`  ON `tmp_ss_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_ls_cert`;
CREATE TEMPORARY TABLE `tmp_ls_cert` SELECT DISTINCT `AdminID`, `CertificateName`, `CertificateDate` FROM
    `1.CoachMgmtCredentialsStatusDynamic`
WHERE
    `1.CoachMgmtCredentialsStatusDynamic`.`CertificateName` LIKE '%Fingerprinting';
CREATE INDEX `idx_tmp_ls_cert_AdminID`  ON `tmp_ls_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_risk_cert`;
CREATE TEMPORARY TABLE `tmp_risk_cert` SELECT DISTINCT `AdminID`,  `RiskStatus` AS `CertificateName`, `RiskExpireDate` AS `CertificateDate` FROM
    `1.CoachMgmtCredentialsStatusDynamic`;
CREATE INDEX `idx_tmp_risk_cert_AdminID`  ON `tmp_risk_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

-- SELECT * FROM `1.CoachMgmtCredentialsStatusDynamic`;

-- Merge CoachMgmtAdminInfo & CoachMgmtCredentialsStatusDynamic

DROP TABLE IF EXISTS `1.CoachMgmtCredentals`;

CREATE TABLE `1.CoachMgmtCredentals` SELECT 
    cmc.*,
    IFNULL(format_date(sh.`CertificateDate`),'') AS `Safe_Haven_Date`,
    IFNULL(format_date(cdc.`CertificateDate`),'') AS `Concussion_Awareness_Date`,
    IFNULL(format_date(sca.`CertificateDate`),'') AS `Sudden_Cardiac_Arrest_Date`,
    IFNULL(format_date(ls.`CertificateDate`),'') AS `CA_LiveScan_Date`,
    IF(ISNULL(ss.`CertificateDate`), '', IF(format_date(ss.`SafeSportExpireDate`) >= NOW(), format_date(ss.`CertificateDate`), 'Expired')) AS `SafeSport_Date`,
    IF(ISNULL(ss.`SafeSportExpireDate`), '', format_date(ss.`SafeSportExpireDate`)) AS `SafeSport_Expire_Date`,
    IFNULL(risk.`CertificateName`,'') AS `Risk_Status`,
    IFNULL(format_date(risk.`CertificateDate`),'') AS `Risk_Expire_Date`
FROM
    `1.CoachMgmtAdminInfo` cmc
        LEFT JOIN
    `tmp_sh_cert` sh ON cmc.`AdminID` = sh.`AdminID`
        LEFT JOIN
    `tmp_cdc_cert` cdc ON cmc.`AdminID` = cdc.`AdminID`
        LEFT JOIN
    `tmp_sca_cert` sca ON cmc.`AdminID` = sca.`AdminID`
        LEFT JOIN
    `tmp_ss_cert` ss ON cmc.`AdminID` = ss.`AdminID`
        LEFT JOIN
    `tmp_ls_cert` ls ON cmc.`AdminID` = ls.`AdminID`
        LEFT JOIN
    `tmp_risk_cert` risk ON cmc.`AdminID` = risk.`AdminID`
ORDER BY `MY` DESC, `Section`, `Area`, `Region`,FIELD(`CertificationDesc`, 'National Coach', 'Advanced (19U) Coach','Intermediate (14U) Coach','12U Coach','10U Coach','8U Coach','8U Soccer Adventure','6U Coach','6U Soccer Exploration','Playground/Schoolyard Activity Leader','Kickstart Soccer','');

SELECT 
    *, HealthSafetyComplete(`Safe_Haven_Date`,`Concussion_Awareness_Date`,`Sudden_Cardiac_Arrest_Date`,`SafeSport_Date`,`Risk_Status`) AS 'Health & Safety'
FROM
    `1.CoachMgmtCredentals`;
