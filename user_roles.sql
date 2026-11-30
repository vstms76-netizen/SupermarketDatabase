
--ADMIN USER AND ROLE--
CREATE USER IF NOT EXISTS 'Admin'@'localhost'
IDENTIFIED BY 'Admin2026';

CREATE ROLE IF NOT EXISTS 'AdminRole'@'localhost';

GRANT ALL PRIVILEGES
ON `supermarket`.*
TO 'AdminRole'@'localhost';

GRANT 'SalesRole' TO 'Sales_Staff'@'localhost';
SET DEFAULT ROLE 'Admin' TO 'Admin'@'localhost';


--SALES STAFF AND ROLE--
CREATE USER IF NOT EXISTS 'Sales_Staff'@'localhost'
IDENTIFIED BY 'Sales2026';

CREATE ROLE IF NOT EXISTS 'SalesRole'@'localhost';


GRANT SELECT ON'supermarket'.products
TO 'SalesRole'@'localhost';

GRANT SELECT ON'supermarket'.product_categories
TO 'SalesRole'@'localhost';

GRANT SELECT, Insert ON'supermarket'.sales
TO 'SalesRole'@'localhost';

GRANT SELECT ON'supermarket'.locations
TO 'SalesRole'@'localhost';

GRANT 'SalesRole' TO 'Sales_Staff'@'localhost';

SET DEFAULT ROLE 'SalesRole' TO 'Sales_Staff'@'localhost';


--INVENTORY MANAGER AND ROLE--
CREATE USER IF NOT EXISTS 'Inventory_Manager'@'localhost'
IDENTIFIED BY 'InvManager2026';

CREATE ROLE IF NOT EXISTS 'InvManagerRole'@'localhost';

GRANT SELECT, UPDATE, DELETE ON'supermarket'.products
TO 'InvManagerRole'@'localhost';

GRANT SELECT ON'supermarket'.product_categories
TO 'InvManagerRole'@'localhost';

GRANT INSERT, SELECT, UPDATE ON'supermarket'.supplier
TO 'InvManagerRole'@'localhost';

GRANT SELECT ON'supermarket'.locations
TO 'InvManagerRole'@'localhost';

GRANT SELECT ON'supermarket'.shippers
TO 'InvManagerRole'@'localhost';

GRANT INSERT ,SELECT, UPDATE ON'supermarket'.shipping
TO 'InvManagerRole'@'localhost';

GRANT 'InvManagerRole' TO 'Inventory_Manager'@'localhost';

SET DEFAULT ROLE 'InvManagerRole' TO 'Inventory_Manager'@'localhost';
