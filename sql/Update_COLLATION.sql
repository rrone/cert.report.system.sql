
-- utf8mb4_0900_ai_ci
SELECT *
FROM information_schema.TABLES ;



SELECT CONCAT('ALTER TABLE `', table_name, '` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;') AS alter_statements
FROM information_schema.TABLES 
WHERE table_schema = 'ayso1ref_services' AND `TABLE_COLLATION` <> 'utf8mb4_0900_ai_ci';


SELECT *
FROM information_schema.TABLES ;

