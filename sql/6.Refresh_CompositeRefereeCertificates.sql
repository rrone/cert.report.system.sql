USE `ayso1ref_services`;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `1.CompositeRefereeCertificates`;

CREATE TABLE `1.CompositeRefereeCertificates` SELECT * FROM
    `1.AdminLicenseGradeRefereeHighest`;

ALTER TABLE `1.CompositeRefereeCertificates` 
CHANGE COLUMN `PostalCode` `Zipcode` TEXT NULL DEFAULT NULL;

CREATE INDEX `idx_1.CompositeRefereeCertificates_AdminID`  ON `1.CompositeRefereeCertificates` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_sh_cert`;
CREATE TEMPORARY TABLE `tmp_sh_cert` SELECT DISTINCT `AdminID`, `CertificationDesc`, `CertificationDate` FROM
    `1.AdminCredentialsStatusDynamic`
WHERE
    `1.AdminCredentialsStatusDynamic`.`CertificationDesc` LIKE '%Safe Haven';
CREATE INDEX `idx_tmp_sh_cert_AdminID`  ON `tmp_sh_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_cdc_cert`;
CREATE TEMPORARY TABLE `tmp_cdc_cert` SELECT DISTINCT `AdminID`, `CertificationDesc`, `CertificationDate` FROM
    `1.AdminCredentialsStatusDynamic`
WHERE
    `1.AdminCredentialsStatusDynamic`.`CertificationDesc` LIKE '%Concussion%';
CREATE INDEX `idx_tmp_cdc_cert_AdminID`  ON `tmp_cdc_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TEMPORARY TABLE IF EXISTS `tmp_sca_cert`;
CREATE TEMPORARY TABLE `tmp_sca_cert` SELECT DISTINCT `AdminID`, `CertificationDesc`, `CertificationDate` FROM
    `1.AdminCredentialsStatusDynamic`
WHERE
    `1.AdminCredentialsStatusDynamic`.`CertificationDesc` LIKE '%Cardiac%';
CREATE INDEX `idx_tmp_sca_cert_AdminID`  ON `tmp_sca_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_ss_cert`;
CREATE TEMPORARY TABLE `tmp_ss_cert` SELECT DISTINCT `AdminID`, `CertificationDesc`, `CertificationDate`, `SafeSportExpireDate` FROM
    `1.AdminCredentialsStatusDynamic`
WHERE
    `1.AdminCredentialsStatusDynamic`.`CertificationDesc` LIKE '%SafeSport%';
CREATE INDEX `idx_tmp_ss_cert_AdminID`  ON `tmp_ss_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_ls_cert`;
CREATE TEMPORARY TABLE `tmp_ls_cert` SELECT DISTINCT `AdminID`, `CertificationDesc`, `CertificationDate` FROM
    `1.AdminCredentialsStatusDynamic`
WHERE
    `1.AdminCredentialsStatusDynamic`.`CertificationDesc` LIKE '%Fingerprinting';
CREATE INDEX `idx_tmp_ls_cert_AdminID`  ON `tmp_ls_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_risk_cert`;
CREATE TEMPORARY TABLE `tmp_risk_cert` SELECT DISTINCT `AdminID`, `RiskStatus` AS `CertificationDesc`, `RiskExpireDate` AS `CertificationDate` FROM
    `1.AdminCredentialsStatusDynamic`;
CREATE INDEX `idx_tmp_risk_cert_AdminID`  ON `tmp_risk_cert` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

DROP TABLE IF EXISTS `tmp_phone`;
CREATE  TABLE `tmp_phone` SELECT DISTINCT `AdminID`, `CellPhone` FROM
    `1.VolunteerInfo`;
CREATE INDEX `idx_tmp_cellphone_AdminID`  ON `tmp_phone` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;

UPDATE `1.CompositeRefereeCertificates`  SET `CertificationDesc` = '8U Official' WHERE `CertificationDesc` LIKE 'U-8 Official%';

ALTER TABLE `1.CompositeRefereeCertificates` 
DROP COLUMN `Address`;

DROP TABLE IF EXISTS `crs_rpt_ref_certs`;

CREATE TABLE `crs_rpt_ref_certs` SELECT 
    DISTINCT c.*,
    IFNULL(sh.`CertificationDate`,'') AS `Safe_Haven_Date`,
    IFNULL(cdc.`CertificationDate`,'') AS `Concussion_Awareness_Date`,
    IFNULL(sca.`CertificationDate`,'') AS `Sudden_Cardiac_Arrest_Date`,
    IFNULL(ls.`CertificationDate`,'') AS `LiveScan_Date`,
    IF(ISNULL(ss.`CertificationDate`), '', IF(STR_TO_DATE(NULLIF(ss.`SafeSportExpireDate`, ''), '%Y-%m-%d') >= NOW(), ss.`CertificationDate`, 'Expired')) AS `SafeSport_Date`,
    IF(ISNULL(ss.`SafeSportExpireDate`), '', STR_TO_DATE(NULLIF(ss.`SafeSportExpireDate`, ''), '%Y-%m-%d')) AS `SafeSport_Expire_Date`,
    IFNULL(risk.`CertificationDesc`,'') AS `Risk_Status`,
    IFNULL(risk.`CertificationDate`,'') AS `Risk_Expire_Date`,
    IFNULL(cell.`CellPhone`,'') AS `Cell_Phone`
FROM
    `1.CompositeRefereeCertificates` c
        LEFT JOIN
    `tmp_sh_cert` sh ON c.`AdminID` = sh.`AdminID`
        LEFT JOIN
    `tmp_cdc_cert` cdc ON c.`AdminID` = cdc.`AdminID`
        LEFT JOIN
    `tmp_sca_cert` sca ON c.`AdminID` = sca.`AdminID`
        LEFT JOIN
    `tmp_ss_cert` ss ON c.`AdminID` = ss.`AdminID`
        LEFT JOIN
    `tmp_ls_cert` ls ON c.`AdminID` = ls.`AdminID`
        LEFT JOIN
    `tmp_risk_cert` risk ON c.`AdminID` = risk.`AdminID`
        LEFT JOIN
    `tmp_phone` cell ON c.`AdminID` = cell.`AdminID`

ORDER BY `MY` DESC, `Section`, `Area`, `Region`;

ALTER TABLE `crs_rpt_ref_certs` 
CHANGE COLUMN `Region` `Region` VARCHAR(20) CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_0900_ai_ci' NULL DEFAULT NULL ;
UPDATE `crs_rpt_ref_certs` SET `Region` = ABS(`Region`);

ALTER TABLE `crs_rpt_ref_certs` 
ADD INDEX `idx_crs_rpt_ref_certs_AdminID` (`AdminID` ASC, `Region` ASC, `Section` ASC, `Area` ASC, `First_Name` ASC, `Last_Name` ASC) VISIBLE;

ALTER TABLE `crs_rpt_ref_certs` 
ADD COLUMN `SAR` TEXT NULL AFTER `MY`, 
CHANGE COLUMN `Cell_Phone` `Cell_Phone` LONGTEXT CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_0900_ai_ci' NOT NULL AFTER `Zipcode`;

UPDATE `crs_rpt_ref_certs` SET `SAR` = CONCAT(`Section`,'/',`Area`,'/',`Region`);

UPDATE `crs_rpt_ref_certs` SET `Email` = LOWER(`Email`);

-- /* fix Matthew Gonzalez-Valenzuela */
-- UPDATE `crs_rpt_ref_certs` SET `CertificationDesc`='Intermediate Referee', `CertificationDate`='2022-02-22' WHERE AdminID='69526-398429';

/* rename Rick Roberts */
UPDATE `crs_rpt_ref_certs` SET `First_Name` = 'Rick' WHERE `AdminID` = '27134-804043';
/* end fixes */

UPDATE `crs_rpt_ref_certs` SET `SafeSport_Date` = 'Youth - Not Required' WHERE COALESCE(`SafeSport_Date`, '') = '' AND `Risk_Status` = 'Blue';
UPDATE `crs_rpt_ref_certs` SET `LiveScan_Date` = 'Youth - Not Required' WHERE COALESCE(`LiveScan_Date`, '') = '' AND `Risk_Status` = 'Blue';

-- Update Tables for Referee Scheduler
DROP TABLE IF EXISTS `rs_refs`;
CREATE TABLE `rs_refs` SELECT * FROM
    `crs_rpt_ref_certs`;
ALTER TABLE `rs_refs` ADD INDEX (`AdminID`);

ALTER TABLE `rs_refs` 
ADD COLUMN `Name` TEXT NULL AFTER `Region`;

UPDATE `rs_refs` SET `Name` = CONCAT(`First_Name`, ' ', `Last_Name`); 

DROP TABLE IF EXISTS tmp_refUpdate;
CREATE TEMPORARY TABLE tmp_refUpdate SELECT 
	*
FROM
	(SELECT 
		r.*
	FROM
		rs_refs r
	LEFT JOIN `rs_refNicknames` n ON r.AdminID = n.AdminID
	WHERE
		n.AdminID IS NULL) new;
				
INSERT INTO `rs_refNicknames` (`AdminID`, `AYSOID`,`Name`, `Nickname`)
SELECT DISTINCT `AdminID`, '', `Name`, `Name` FROM tmp_refUpdate;

/* remove duplicates from `rs_refNicknames` */
DROP TABLE IF EXISTS tmp_refNicknames;
CREATE TABLE tmp_refNicknames SELECT DISTINCT `AdminID`, `Name`, `Nickname` FROM `rs_refNicknames`;

TRUNCATE TABLE `rs_refNicknames`;
ALTER TABLE `rs_refNicknames` AUTO_INCREMENT=0;
INSERT INTO `rs_refNicknames` (`AdminID`, `AYSOID`,`Name`, `Nickname`)
SELECT `AdminID`, ' ',`Name`, `Nickname` FROM tmp_refNicknames;
DROP TABLE IF EXISTS tmp_refNicknames;
/* end remove */

-- Update timestamp table  
SET time_zone='+00:00';
DROP TABLE IF EXISTS `crs_rpt_lastUpdate`;  
CREATE TABLE `crs_rpt_lastUpdate` SELECT NOW() AS timestamp;
ALTER TABLE crs_rpt_lastUpdate
CHANGE COLUMN `timestamp` `timestamp` DATETIME NOT NULL DEFAULT '1901-01-01 00:00:00' ;
ALTER TABLE crs_rpt_lastUpdate ADD UNIQUE (`timestamp`);

CALL `RefreshRefereeInstructors`('MY2026');

CALL `RefreshRefereeInstructorEvaluators`('MY2026');

CALL `RefreshRefereeAssessors`('MY2026');

CALL `RefreshRefereeSafeSportExpiration`();

-- for S1 
SELECT 
    *, HealthSafetyComplete(`MY`, 'MY2026',`Safe_Haven_Date`,`Concussion_Awareness_Date`,`Sudden_Cardiac_Arrest_Date`,`SafeSport_Date`,`Risk_Status`) AS 'Health & Safety'
FROM
    `crs_rpt_ref_certs`
WHERE Section = '1' AND `MY` >= 'MY2021'
ORDER BY `Section`, `Area`, `Region`, 'Last_Name';
