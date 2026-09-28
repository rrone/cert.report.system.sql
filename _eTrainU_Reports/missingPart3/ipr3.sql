DROP TABLE IF EXISTS ip;
CREATE TABLE ip SELECT * FROM
    `ayso1ref`.`instructorpositionreport_2025-11-04-10-10-50`
WHERE
    `Instructor Position` <> 'Referee Instructor Evaluator';
    
SELECT * FROM `ip`;

DROP TABLE IF EXISTS `ri`;
CREATE TABLE `ri` SELECT DISTINCT `First Name`, `Last Name`, `Username`, `Email`, `Area`, `Region` FROM
    `ip`;
    
SELECT * FROM `ri`;

DROP TABLE IF EXISTS `ri3`;
CREATE TABLE `ri3` SELECT DISTINCT `First Name`, `Last Name`, `Username`, `Email`, `Area`, `Region`, `Instructor Position` FROM
    `ip`
    WHERE `Instructor Position` <> 'Regional Referee Instructor'
    ORDER BY `Username`, FIELD(`Instructor Position`, 'National Referee Instructor', 'Advanced Referee Instructor', 'Intermediate Referee Instructor');

SELECT * FROM `ri3`;

DROP TABLE IF EXISTS `natpart3`;
CREATE TABLE `natpart3` SELECT a.*, b.`Instructor Position` 'National Referee Instructor' FROM 
`ri` a LEFT JOIN `ri3` b ON a.`Username` = b.`Username`
WHERE b.`Instructor Position` = 'National Referee Instructor' ;

SELECT 
    *
FROM
    `natpart3`;
    
DROP TABLE IF EXISTS `advpart3`;
CREATE TABLE `advpart3` SELECT a.*, b.`Instructor Position` 'Advanced Referee Instructor' FROM 
`ri` a LEFT JOIN `ri3` b ON a.`Username` = b.`Username`
WHERE b.`Instructor Position` = 'Advanced Referee Instructor' ;

SELECT 
    *
FROM
    `advpart3`;

DROP TABLE IF EXISTS `intpart3`;
CREATE TABLE `intpart3` SELECT a.*, b.`Instructor Position` 'Intermediate Referee Instructor' FROM 
`ri` a LEFT JOIN `ri3` b ON a.`Username` = b.`Username`
WHERE b.`Instructor Position` = 'Intermediate Referee Instructor' ;

SELECT 
    *
FROM
    `intpart3`;

