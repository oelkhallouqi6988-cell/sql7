CREATE DATABASE IF NOT EXISTS banque_demo
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_unicode_ci;

USE banque_demo;
CREATE TABLE IF NOT EXISTS compte (
    id INT NOT NULL AUTO_INCREMENT,
    titulaire VARCHAR(100) NOT NULL,
    solde DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id)
) ENGINE = InnoDB;
DESCRIBE compte;
INSERT INTO compte (titulaire, solde)
VALUES ('Alice', 1000.00),
       ('Bob', 500.00);
SELECT id, titulaire, solde FROM compte;
BEGIN;

UPDATE compte
SET solde = solde - 200
WHERE titulaire = 'Alice';

UPDATE compte
SET solde = solde + 200
WHERE titulaire = 'Bob';

COMMIT;
SELECT * FROM compte;
BEGIN;

UPDATE compte
SET solde = solde - 2000
WHERE titulaire = 'Alice';

UPDATE compte
SET solde = solde + 2000
WHERE titulaire = 'Bob';

ROLLBACK;
SELECT * FROM compte;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

BEGIN;
SELECT solde FROM compte WHERE titulaire = 'Alice';
UPDATE compte SET solde = solde + 100 WHERE titulaire = 'Alice';
COMMIT;
SELECT solde FROM compte WHERE titulaire = 'Alice';
BEGIN;

SELECT solde
FROM compte
WHERE titulaire = 'Alice'
FOR UPDATE;

UPDATE compte
SET solde = solde + 10
WHERE titulaire = 'Alice';

COMMIT;
CREATE USER if NOT EXISTS 'app_user'@'localhost'
IDENTIFIED BY 'P@ssw0rd!';

GRANT SELECT, INSERT, UPDATE
ON banque_demo.compte
TO 'app_user'@'localhost';

FLUSH PRIVILEGES;
