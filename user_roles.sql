CREATE USER IF NOT EXISTS 'Admin'@'localhost'
IDENTIFIED BY 'Admin2026';

CREATE ROLE IF NOT EXISTS 'AdminRole';

GRANT ALL PRIVILEGES
ON `supermarket`.*
TO 'AdminRole';

GRANT 'AdminRole'
TO 'Admin'@'localhost';

SET DEFAULT ROLE 'AdminRole'
FOR 'Admin'@'localhost';


CREATE USER IF NOT EXISTS 'Sales_Staff'@'localhost'
IDENTIFIED BY 'Sales2026';

CREATE ROLE IF NOT EXISTS 'SalesRole';

GRANT SELECT
ON `supermarket`.`products`
TO 'SalesRole';

GRANT SELECT
ON `supermarket`.`product_categories`
TO 'SalesRole';

GRANT SELECT, INSERT
ON `supermarket`.`sales`
TO 'SalesRole';

GRANT SELECT, INSERT
ON `supermarket`.`sales_items`
TO 'SalesRole';

GRANT SELECT
ON `supermarket`.`locations`
TO 'SalesRole';

GRANT 'SalesRole'
TO 'Sales_Staff'@'localhost';

SET DEFAULT ROLE 'SalesRole'
FOR 'Sales_Staff'@'localhost';


CREATE USER IF NOT EXISTS 'Inventory_Manager'@'localhost'
IDENTIFIED BY 'InvManager2026';

CREATE ROLE IF NOT EXISTS 'InvManagerRole';

GRANT SELECT, UPDATE, DELETE
ON `supermarket`.`products`
TO 'InvManagerRole';

GRANT SELECT
ON `supermarket`.`product_categories`
TO 'InvManagerRole';

GRANT INSERT, SELECT, UPDATE
ON `supermarket`.`suppliers`
TO 'InvManagerRole';

GRANT SELECT
ON `supermarket`.`locations`
TO 'InvManagerRole';

GRANT SELECT
ON `supermarket`.`shippers`
TO 'InvManagerRole';

GRANT INSERT, SELECT, UPDATE
ON `supermarket`.`shipping`
TO 'InvManagerRole';

GRANT 'InvManagerRole'
TO 'Inventory_Manager'@'localhost';

SET DEFAULT ROLE 'InvManagerRole'
FOR 'Inventory_Manager'@'localhost';