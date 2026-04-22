# 1

CREATE SCHEMA IF NOT EXISTS `pandemic`;
USE pandemic;

SELECT * FROM infectious_cases LIMIT 20;


# 2

CREATE TABLE countries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Entity VARCHAR(255),
    Code VARCHAR(10)
);

INSERT INTO countries (Entity, Code)
SELECT DISTINCT Entity, Code
FROM infectious_cases;

ALTER TABLE infectious_cases
ADD COLUMN country_id INT FIRST;

UPDATE infectious_cases ic
JOIN countries c 
  ON ic.Entity = c.Entity AND ic.Code = c.Code
SET ic.country_id = c.id;

ALTER TABLE infectious_cases
ADD FOREIGN KEY (country_id) REFERENCES countries(id);

ALTER TABLE infectious_cases
DROP COLUMN Entity,
DROP COLUMN Code;

SELECT COUNT(*) FROM infectious_cases;


# 3

SELECT 
    country_id,
    AVG(Number_rabies) AS avg_rabies,
    MIN(Number_rabies) AS min_rabies,
    MAX(Number_rabies) AS max_rabies,
    SUM(Number_rabies) AS sum_rabies
FROM infectious_cases
WHERE Number_rabies IS NOT NULL AND Number_rabies <> ''
GROUP BY country_id
ORDER BY avg_rabies DESC
LIMIT 20;


# 4

SELECT 
	country_id,
	Year, 
	MAKEDATE(Year,1) as date, 
	CURDATE() as current, 
	DATEDIFF(CURDATE(), MAKEDATE(Year, 1)) as diff
FROM infectious_cases
LIMIT 20;


# 5

DROP FUNCTION IF EXISTS day_diff;

DELIMITER //
CREATE FUNCTION day_diff(Year INT) 
RETURNS INT
DETERMINISTIC  
NO SQL 
BEGIN 
	DECLARE result INT; 
	SET result = DATEDIFF(CURDATE(), MAKEDATE(Year, 1)); 
	RETURN result; 
END // 
DELIMITER ;

SELECT 
	country_id,
	Year, 
	day_diff(Year) as diff
FROM infectious_cases
LIMIT 20;









