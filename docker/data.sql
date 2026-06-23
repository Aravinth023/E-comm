-- =========================================
-- DATABASE SETUP
-- =========================================
CREATE DATABASE IF NOT EXISTS `sports_center`;
USE `sports_center`;

-- =========================================
-- DROP TABLES (SAFE RESET)
-- =========================================
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Type;
DROP TABLE IF EXISTS Brand;

-- =========================================
-- BRAND TABLE
-- =========================================
CREATE TABLE Brand (
                       Id INT AUTO_INCREMENT PRIMARY KEY,
                       Name VARCHAR(255) NOT NULL
);

INSERT INTO Brand (Name) VALUES
                             ('Adidas'),
                             ('ASICS'),
                             ('Victor'),
                             ('Yonex'),
                             ('Puma'),
                             ('Nike'),
                             ('Babolat');

-- =========================================
-- TYPE TABLE
-- =========================================
CREATE TABLE Type (
                      Id INT AUTO_INCREMENT PRIMARY KEY,
                      Name VARCHAR(255) NOT NULL
);

INSERT INTO Type (Name) VALUES
                            ('Shoes'),
                            ('Rackets'),
                            ('Football'),
                            ('Kit Bags');

-- =========================================
-- PRODUCT TABLE
-- =========================================
CREATE TABLE Product (
                         Id INT AUTO_INCREMENT PRIMARY KEY,
                         Name VARCHAR(255) NOT NULL,
                         Description TEXT,
                         Price DECIMAL(10,2) NOT NULL,
                         PictureUrl VARCHAR(255),
                         ProductTypeId INT NOT NULL,
                         ProductBrandId INT NOT NULL,
                         FOREIGN KEY (ProductTypeId) REFERENCES Type(Id),
                         FOREIGN KEY (ProductBrandId) REFERENCES Brand(Id)
);

-- =========================================
-- PRODUCT DATA
-- =========================================

-- ======================
-- SHOES
-- ======================
INSERT INTO Product VALUES
                        (NULL,'Adidas Quick Force Indoor Badminton Shoes','Indoor shoes with EVA cushioning',3500,'images/Product/adidas_shoe-1.png',1,1),
                        (NULL,'Adidas Quick Force Indoor Badminton Shoes','Indoor shoes lightweight design',3375,'images/Product/adidas_shoe-2.png',1,1),
                        (NULL,'Adidas Quick Force Indoor Badminton Shoes','Indoor shoes stable grip',3375,'images/Product/adidas_shoe-3.png',1,1),

                        (NULL,'Asics Gel Rocket 8','Court shoes for indoor sports',4249,'images/Product/asics_shoe-1.png',1,2),
                        (NULL,'Asics Gel Rocket 8','Durable and stable performance',3499,'images/Product/asics_shoe-2.png',1,2),
                        (NULL,'Asics Gel Rocket 8','Budget-friendly court shoe',3499,'images/Product/asics_shoe-3.png',1,2),

                        (NULL,'Victor SHW503 F','Badminton shoes lightweight',2392,'images/Product/victor_shoe-1.png',1,3),
                        (NULL,'Victor SHW503 F','Comfortable and durable',3000,'images/Product/victor_shoe-2.png',1,3),

                        (NULL,'Yonex Super Ace Light','Shock absorption and stability',2590,'images/Product/yonex_shoe-1.png',1,4),
                        (NULL,'Yonex Super Ace Light','High resilience shoe',3500,'images/Product/yonex_shoe-2.png',1,4),
                        (NULL,'Yonex Super Ace Light','Comfort fit technology',3700,'images/Product/yonex_shoe-3.png',1,4),

                        (NULL,'Puma Cricket Shoes','Comfort for long matches',4999,'images/Product/puma_shoe-1.png',1,5),
                        (NULL,'Puma Cricket Shoes','Improved grip',5200,'images/Product/puma_shoe-2.png',1,5),
                        (NULL,'Puma Cricket Shoes','High durability',5700,'images/Product/puma_shoe-3.png',1,5),

                        (NULL,'Babolat Shadow Spirit','Mens badminton shoes',4125,'images/Product/babolat_shoe-1.png',1,7),
                        (NULL,'Babolat Shadow Tour','Premium badminton shoe',5249,'images/Product/babolat_shoe-2.png',1,7),
                        (NULL,'Babolat Shadow Team','Women badminton shoe',2999,'images/Product/babolat_shoe-3.png',1,7);

-- ======================
-- RACKETS
-- ======================
INSERT INTO Product VALUES
                        (NULL,'Yonex VCORE Pro 100','Tennis racquet for power',6099,'images/Product/yonex-racket-1.png',2,4),
                        (NULL,'Yonex VCORE Pro 100','Advanced performance racquet',6399,'images/Product/yonex-racket-2.png',2,4),
                        (NULL,'Yonex VCORE Pro 100 2019','Professional racquet',13299,'images/Product/yonex-racket-3.png',2,4),

                        (NULL,'Babolat Boost D','Lightweight tennis racquet',6999,'images/Product/babolat-racket-1.png',2,7),
                        (NULL,'Babolat Pure Aero','High spin racquet',13000,'images/Product/babolat-racket-2.png',2,7),
                        (NULL,'Babolat Pure Drive VS','Premium racquet set',34000,'images/Product/babolat-racket-3.png',2,7);

-- ======================
-- FOOTBALL
-- ======================
INSERT INTO Product VALUES
                        (NULL,'Adidas FIFA World Cup Ball','Official match ball design',2499,'images/Product/adidas_football-1.png',3,1),
                        (NULL,'Adidas FIFA Ball','Seamless surface design',3200,'images/Product/adidas_football-2.png',3,1),
                        (NULL,'Adidas Top Glider','Durable training ball',2499,'images/Product/adidas_football-3.png',3,1),

                        (NULL,'Nike Pitch Football','Durable TPU material',1525,'images/Product/Nike-Football-1.png',3,6),
                        (NULL,'Nike City Football','Stylish football design',1525,'images/Product/Nike-Football-2.png',3,6),
                        (NULL,'Nike Mercurial Football','High visibility ball',1450,'images/Product/Nike-Football-3.png',3,6);

-- ======================
-- KIT BAGS
-- ======================
INSERT INTO Product VALUES
                        (NULL,'Babolat Team Line Bag','12 racquet capacity',4550,'images/Product/babolat-kitback-1.png',4,7),
                        (NULL,'Babolat Pure Strike Bag','Premium kit bag',9799,'images/Product/babolat-kitback-2.png',4,7),
                        (NULL,'Babolat Team Line Bag Silver','Durable tennis bag',4550,'images/Product/babolat-kitback-3.png',4,7),

                        (NULL,'Yonex Kit Bag Black','Compact badminton bag',1999,'images/Product/yonex-kitback-1.png',4,4),
                        (NULL,'Yonex Kit Bag Blue','Lightweight kit bag',1499,'images/Product/yonex-kitback-2.png',4,4),
                        (NULL,'Yonex Kit Bag Grey','Stylish sports bag',1499,'images/Product/yonex-kitback-3.png',4,4);

-- =========================================
-- TEST QUERIES
-- =========================================
SELECT * FROM Brand;
SELECT * FROM Type;
SELECT * FROM Product;