USE `ayso1ref_services`;

SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

DROP TABLE IF EXISTS `1.AdminLicenseGradeRefereeHighest`;

CREATE TABLE `1.AdminLicenseGradeRefereeHighest` SELECT DISTINCT * FROM
    `crs_admin_info`
ORDER BY MY DESC, FIELD(`CertificationDesc`,
        'National Referee',
        'National 2 Referee',
        'Advanced Referee',
        'Intermediate Referee',
        'Regional Referee',
        'Regional Referee & Safe Haven Referee',
        'Assistant Referee',
        'Asst. Referee',
        'Assistant Referee & Safe Haven Referee',
        'U-8 Official',
        '8U Official',
        'U-8 Official & Safe Haven Referee',
        'Z-Online 8U Official',
        ''), `CertificationDate` ASC, `Area` , `Region`, `Last_Name`;

ALTER TABLE `1.AdminLicenseGradeRefereeHighest` 
CHANGE COLUMN `DOB` `DOB` VARCHAR(20) NULL DEFAULT NULL ;
DELETE FROM `1.AdminLicenseGradeRefereeHighest` WHERE `CertificationDesc` = '';

CREATE INDEX `idx_1.AdminLicenseGradeRefereeHighest_AdminID`  ON `1.AdminLicenseGradeRefereeHighest` (AdminID) COMMENT '' ALGORITHM DEFAULT LOCK DEFAULT;
    
DROP TABLE IF EXISTS `tmpAdminLicenseGradeRefereeHighest`;

CREATE TABLE `tmpAdminLicenseGradeRefereeHighest` SELECT * FROM
    (SELECT 
        *,
            @rank:=IF(@id = CONCAT(`AdminID`, `Region`), @rank + 1, 1) `rank`,
            @id:=`AdminID` `id`
    FROM
        (SELECT 
        *
    FROM
        `1.AdminLicenseGradeRefereeHighest`) ordered
    GROUP BY `AdminID` , `Region`
    ORDER BY FIELD(`CertificationDesc`, 'National Referee', 'National 2 Referee', 'Advanced Referee', 'Intermediate Referee', 'Regional Referee', 'Regional Referee & Safe Haven Referee', 'Assistant Referee', 'Asst. Referee', 'Assistant Referee & Safe Haven Referee', '8U Official', 'U-8 Official & Safe Haven Referee', 'Z-Online 8U Official', '') , `CertificationDate` ASC) grouped
WHERE
    `rank` = 1
ORDER BY CAST(`Section` AS UNSIGNED), `Area`, CAST(`Region` AS UNSIGNED), `Last_Name`;

ALTER TABLE `tmpAdminLicenseGradeRefereeHighest` 
DROP COLUMN `rank`,
DROP COLUMN `id`;

DROP TABLE IF EXISTS `1.AdminLicenseGradeRefereeHighest`;

ALTER TABLE `tmpAdminLicenseGradeRefereeHighest` 
RENAME TO  `1.AdminLicenseGradeRefereeHighest`;

SELECT 
    *
FROM
    `1.AdminLicenseGradeRefereeHighest`;
    
    
