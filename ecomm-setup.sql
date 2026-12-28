CREATE DATABASE IF NOT EXISTS ecomm;
USE ecomm;
CREATE TABLE IF NOT EXISTS user (email VARCHAR(150) PRIMARY KEY, username VARCHAR(100), password VARCHAR(100), phone VARCHAR(20), role VARCHAR(20) DEFAULT 'ROLE_USER', active BOOLEAN DEFAULT TRUE);
CREATE TABLE IF NOT EXISTS category (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), description VARCHAR(500));
CREATE TABLE IF NOT EXISTS products (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), price FLOAT, description VARCHAR(500), CategoryName VARCHAR(100), imagepath VARCHAR(500));
CREATE TABLE IF NOT EXISTS cart (id INT AUTO_INCREMENT PRIMARY KEY, productid INT, qty INT, userid VARCHAR(150));
-- Local demo data
INSERT IGNORE INTO user VALUES ('admin@foodhub.test','Admin','admin123','0000000000','ROLE_ADMIN',1);
INSERT IGNORE INTO category VALUES (1,'Starters','Small bites'),(2,'Meals','Full meals');
INSERT IGNORE INTO category VALUES (3,'Beverages','Drinks'),(4,'Desserts','Sweet dishes');
INSERT IGNORE INTO products VALUES
(1,'Salmon Dish',350,'Grilled salmon','Meals','https://res.cloudinary.com/foodproject/image/upload/v1521093039/Images/salmon-dish-food-meal-46239.jpg'),
(2,'House Special',220,'Chef special plate','Meals','https://res.cloudinary.com/foodproject/image/upload/v1521093035/Images/pexels-photo-376464.jpg'),
(3,'Fresh Bites',150,'Light starter','Starters','https://res.cloudinary.com/foodproject/image/upload/v1521093035/Images/pexels-photo-461198.jpg');
-- Sample desserts and drinks
INSERT IGNORE INTO products VALUES (4,'Pancakes',180,'Pancakes with fresh fruit','Desserts','https://res.cloudinary.com/foodproject/image/upload/v1521093035/Images/pexels-photo-376464.jpg'),(5,'Fresh Lime Soda',60,'Chilled lime soda','Beverages','drink.svg'),(6,'Cold Coffee',90,'Iced coffee','Beverages','drink.svg');
