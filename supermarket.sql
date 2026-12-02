-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308
-- Generation Time: Dec 02, 2026 at 07:36 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `supermarket`
--

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(100) NOT NULL,
  `department_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`) VALUES
(1, 'Produce'),
(2, 'Dairy'),
(3, 'Meat'),
(4, 'Seafood'),
(5, 'Perishables'),
(6, 'Healthcare/Hygiene');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(100) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `hire_date` date NOT NULL,
  `location_id` int(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `manager_id` int(11) NOT NULL,
  `job_title` varchar(255) NOT NULL,
  `salary` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `full_name`, `email`, `phone`, `hire_date`, `location_id`, `department_id`, `manager_id`, `job_title`, `salary`) VALUES
(1, 'Maria Clara Santos', 'mc.santos@grocerystore.ph', '0917-555-0101', '2021-03-15', 1, 5, 0, 'Branch Manager', 55000.00),
(2, 'Jose Rizalino Reyes', 'jr.reyes@grocerystore.ph', '0917-555-0102', '2021-04-01', 2, 5, 0, 'Branch Manager', 58000.00),
(3, 'Andres Bonifacio Cruz', 'ab.cruz@grocerystore.ph', '0917-555-0103', '2021-05-10', 3, 5, 0, 'Branch Manager', 58000.00),
(4, 'Gabriela Silang Mendoza', 'gs.mendoza@grocerystore.ph', '0917-555-0104', '2021-06-20', 4, 5, 0, 'Branch Manager', 52000.00),
(5, 'Emilio Aguinaldo Bautista', 'ea.bautista@grocerystore.ph', '0917-555-0105', '2021-08-01', 5, 5, 0, 'Branch Manager', 52000.00),
(6, 'Juan Carlos Dela Cruz', 'jc.delacruz@grocerystore.ph', '0918-555-0106', '2022-01-12', 1, 1, 1, 'Produce Specialist', 22000.00),
(7, 'Ana Patricia Villanueva', 'ap.villanueva@grocerystore.ph', '0918-555-0107', '2022-03-18', 1, 2, 1, 'Dairy Stocker', 20500.00),
(8, 'Miguel Angelo Ramos', 'ma.ramos@grocerystore.ph', '0918-555-0108', '2022-07-05', 1, 3, 1, 'Senior Butcher', 26000.00),
(9, 'Sofia Isabel Garcia', 'si.garcia@grocerystore.ph', '0918-555-0109', '2023-02-14', 1, 6, 1, 'Hygiene & Wellness Clerk', 21000.00),
(10, 'Rafael Antonio Torres', 'ra.torres@grocerystore.ph', '0919-555-0110', '2022-02-10', 2, 4, 2, 'Seafood Counter Associate', 23000.00),
(11, 'Camille Joy Fernandez', 'cj.fernandez@grocerystore.ph', '0919-555-0111', '2022-05-22', 2, 1, 2, 'Produce Clerk', 21500.00),
(12, 'Paolo Miguel Navarro', 'pm.navarro@grocerystore.ph', '0919-555-0112', '2022-09-30', 2, 3, 2, 'Meat Cutter', 25000.00),
(13, 'Katrina Mae Aquino', 'km.aquino@grocerystore.ph', '0919-555-0113', '2023-04-11', 2, 5, 2, 'Inventory Coordinator', 28000.00),
(14, 'Daniel Joseph Lim', 'dj.lim@grocerystore.ph', '0920-555-0114', '2022-04-04', 3, 2, 3, 'Dairy & Cold Storage Lead', 27500.00),
(15, 'Bianca Marie Tan', 'bm.tan@grocerystore.ph', '0920-555-0115', '2022-06-15', 3, 6, 3, 'Personal Care Merchandiser', 22500.00),
(16, 'Christian Paul Morales', 'cp.morales@grocerystore.ph', '0920-555-0116', '2022-11-01', 3, 4, 3, 'Fishmonger', 24000.00),
(17, 'Angela Grace Castillo', 'ag.castillo@grocerystore.ph', '0920-555-0117', '2023-05-19', 3, 1, 3, 'Produce Associate', 21500.00),
(18, 'Mark Anthony Mercado', 'ma.mercado@grocerystore.ph', '0921-555-0118', '2022-03-01', 4, 3, 4, 'Butcher Assistant', 21000.00),
(19, 'Princess Diane Ocampo', 'pd.ocampo@grocerystore.ph', '0921-555-0119', '2022-08-14', 4, 5, 4, 'Perishables Supervisor', 29000.00),
(20, 'Jericho Luis Pascual', 'jl.pascual@grocerystore.ph', '0921-555-0120', '2023-01-09', 4, 4, 4, 'Seafood Prep Clerk', 20000.00),
(21, 'Kristine Joy Tolentino', 'kj.tolentino@grocerystore.ph', '0921-555-0121', '2023-06-25', 4, 2, 4, 'Dairy Associate', 19500.00),
(22, 'Carlo Magno Velasco', 'cm.velasco@grocerystore.ph', '0922-555-0122', '2022-05-02', 5, 1, 5, 'Produce Quality Inspector', 23500.00),
(23, 'Clarissa Anne Domingo', 'ca.domingo@grocerystore.ph', '0922-555-0123', '2022-10-17', 5, 6, 5, 'Cleaning & Hygiene Stocker', 19500.00),
(24, 'Francis Xavier Salazar', 'fx.salazar@grocerystore.ph', '0922-555-0124', '2023-03-08', 5, 3, 5, 'Meat Counter Clerk', 21000.00),
(25, 'Denise Nicole Santiago', 'dn.santiago@grocerystore.ph', '0922-555-0125', '2023-07-12', 5, 5, 5, 'Bakery & Perishables Clerk', 20000.00),
(26, 'Jessie Clancy James', 'jc.james@grocerystore.ph', '0934-233-6769', '2024-02-10', 5, 6, 5, 'Produce Clerk', 20000.00),
(27, 'Loriette Pauline Chance', 'lp.chance@grocerystore.ph', '0942-060-6921', '2024-12-13', 2, 6, 5, 'Cashier', 25000.00),
(28, 'Zachary Taylor Ackerman', 'zt.ackerman@grocerystore.ph', '0967-303-1012', '2025-03-15', 3, 6, 5, 'Fishmonger', 22000.00),
(29, 'Joseph Allafair Hummington', 'ja.hummington@grocerystore.ph', '0949-200-3381', '2025-04-01', 3, 6, 5, 'Branch Manager', 21000.00),
(30, 'Brandon Salem Lopez', 'bs.lopez@grocerystore.ph', '0923-112-6784', '2025-06-20', 5, 6, 5, 'Cashier', 25000.00);

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `location_id` int(11) NOT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`location_id`, `address`, `city`) VALUES
(1, '1240 EDSA, Balintawak', 'Quezon City'),
(2, '6789 Ayala Avenue, Bel-Air', 'Makati City'),
(3, '32nd Street corner 9th Avenue, BGC', 'Taguig City'),
(4, 'Gen. Maxilom Avenue, Capitol Site', 'Cebu City'),
(5, 'J.P. Laurel Avenue, Bajada', 'Davao City');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(100) NOT NULL,
  `product_name` char(255) NOT NULL,
  `standard_price` decimal(10,2) NOT NULL,
  `listing_price` decimal(10,2) NOT NULL,
  `category_id` int(100) NOT NULL,
  `supplier_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `standard_price`, `listing_price`, `category_id`, `supplier_id`) VALUES
(1, 'Fuji Apples (1kg)', 120.00, 180.00, 1, 1),
(2, 'Cavendish Bananas (1kg)', 55.00, 85.00, 1, 1),
(3, 'Seedless Red Grapes (500g)', 140.00, 220.00, 1, 1),
(4, 'Sweet Carabao Mangoes (1kg)', 110.00, 165.00, 1, 1),
(5, 'Russet Potatoes (2kg)', 110.00, 165.00, 2, 1),
(6, 'Fresh Broccoli Crown', 75.00, 120.00, 2, 1),
(7, 'Organic Baby Spinach (250g)', 95.00, 150.00, 2, 1),
(8, 'Red Onions (1kg)', 90.00, 140.00, 2, 1),
(9, 'Sharp Cheddar Block (250g)', 145.00, 210.00, 3, 2),
(10, 'Shredded Mozzarella (300g)', 160.00, 245.00, 3, 2),
(11, 'Cream Cheese Spread (225g)', 125.00, 185.00, 3, 2),
(12, 'Parmesan Grated Cheese (100g)', 115.00, 175.00, 3, 2),
(13, 'Whole Fresh Milk (1L)', 70.00, 105.00, 4, 2),
(14, 'Unsweetened Almond Milk (1L)', 115.00, 175.00, 4, 2),
(15, 'Low-Fat UHT Milk (1L)', 68.00, 99.00, 4, 2),
(16, 'Chocolate Flavored Milk (1L)', 75.00, 115.00, 4, 2),
(17, 'Boneless Skinless Chicken Breast (1kg)', 210.00, 290.00, 5, 3),
(18, 'Whole Roasting Chicken (1.5kg)', 250.00, 340.00, 5, 3),
(19, 'Chicken Drumsticks (1kg)', 165.00, 235.00, 5, 3),
(20, 'Chicken Wings (1kg)', 180.00, 255.00, 5, 3),
(21, 'Lean Ground Beef (500g)', 195.00, 275.00, 6, 3),
(22, 'Ribeye Steak Cut (300g)', 420.00, 599.00, 6, 3),
(23, 'Beef Sirloin Cubes (500g)', 230.00, 325.00, 6, 3),
(24, 'Beef Short Ribs (1kg)', 380.00, 520.00, 6, 3),
(25, 'Center-Cut Pork Chops (500g)', 160.00, 230.00, 7, 3),
(26, 'Smoked Streaky Bacon (250g)', 135.00, 195.00, 7, 3),
(27, 'Pork Belly Liempo Strips (1kg)', 290.00, 395.00, 7, 3),
(28, 'Ground Pork Lean (500g)', 140.00, 198.00, 7, 3),
(29, 'Atlantic Salmon Fillet (300g)', 360.00, 495.00, 8, 4),
(30, 'Fresh Tilapia Fillets (500g)', 130.00, 190.00, 8, 4),
(31, 'Deboned Bangus Milkfish (500g)', 155.00, 220.00, 8, 4),
(32, 'Fresh Tuna Steak Slices (500g)', 210.00, 295.00, 8, 4),
(33, 'Chunk Light Tuna in Water (185g)', 45.00, 68.00, 9, 4),
(34, 'Smoked Salmon Slices (150g)', 240.00, 350.00, 9, 4),
(35, 'Sardines in Tomato Sauce (155g)', 22.00, 32.00, 9, 4),
(36, 'Frozen Mixed Vegetables (1kg)', 85.00, 130.00, 10, 5),
(37, 'Pepperoni Stone-Baked Frozen Pizza', 190.00, 285.00, 10, 5),
(38, 'Breaded Chicken Nuggets (500g)', 135.00, 195.00, 10, 5),
(39, 'Whole Wheat Sandwich Loaf', 65.00, 95.00, 11, 6),
(40, 'Artisan Sourdough Boule', 120.00, 185.00, 11, 6),
(41, 'Classic Pandesal Pack (12 pcs)', 35.00, 55.00, 11, 6),
(42, 'Large White Eggs (12 Pack)', 85.00, 120.00, 12, 6),
(43, 'Free-Range Brown Eggs (12 Pack)', 135.00, 185.00, 12, 6),
(44, 'Quail Eggs Tray (24 Pack)', 55.00, 85.00, 12, 6),
(45, 'Fluoride Whitening Toothpaste (150g)', 75.00, 115.00, 13, 7),
(46, 'Moisturizing Body Wash (500ml)', 150.00, 225.00, 13, 7),
(47, '70% Isopropyl Alcohol Disinfectant (500ml)', 65.00, 98.00, 13, 7),
(48, 'All-Purpose Citrus Surface Cleaner (750ml)', 105.00, 160.00, 14, 7),
(49, 'Liquid Laundry Detergent (2L)', 260.00, 375.00, 14, 7),
(50, 'Antibacterial Dishwashing Liquid (500ml)', 58.00, 89.00, 14, 7);

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `department_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`category_id`, `category_name`, `department_id`) VALUES
(1, 'Fruits', 1),
(2, 'Vegetables', 1),
(3, 'Cheese', 2),
(4, 'Milk', 2),
(5, 'Chicken', 3),
(6, 'Beef', 3),
(7, 'Pork', 3),
(8, 'Fresh Fish', 4),
(9, 'Pre-packaged Fish', 4),
(10, 'Frozen Foods', 5),
(11, 'Bread', 5),
(12, 'Eggs', 5),
(13, 'Personal Healthcare', 6),
(14, 'Cleaning Supplies', 6);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `receipt_id` int(100) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `date_time` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`receipt_id`, `employee_id`, `date_time`) VALUES
(1, 6, '2026-11-01 09:15:22'),
(2, 7, '2026-11-02 10:42:10'),
(3, 8, '2026-11-03 14:18:05'),
(4, 9, '2026-11-04 16:30:45'),
(5, 10, '2026-11-05 11:05:12'),
(6, 11, '2026-11-06 15:50:33'),
(7, 12, '2026-11-07 17:12:09'),
(8, 13, '2026-11-08 11:20:14'),
(9, 14, '2026-11-09 13:45:50'),
(10, 15, '2026-11-10 16:10:02'),
(11, 16, '2026-11-11 09:55:19'),
(12, 17, '2026-11-12 14:33:41'),
(13, 18, '2026-11-13 18:05:27'),
(14, 19, '2026-11-14 12:14:55'),
(15, 20, '2026-11-15 10:05:30'),
(16, 21, '2026-11-16 12:40:18'),
(17, 22, '2026-11-17 15:22:44'),
(18, 23, '2026-11-18 17:48:11'),
(19, 24, '2026-11-19 11:19:03'),
(20, 25, '2026-11-20 16:02:51');

-- --------------------------------------------------------

--
-- Table structure for table `sales_items`
--

CREATE TABLE `sales_items` (
  `sales_items_id` int(11) NOT NULL,
  `receipt_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales_items`
--

INSERT INTO `sales_items` (`sales_items_id`, `receipt_id`, `product_id`, `unit_price`, `quantity`) VALUES
(1, 1, 1, 180.00, 2),
(2, 1, 13, 105.00, 1),
(3, 1, 39, 95.00, 1),
(4, 2, 2, 85.00, 3),
(5, 3, 21, 275.00, 2),
(6, 3, 8, 140.00, 1),
(7, 4, 45, 115.00, 2),
(8, 4, 47, 98.00, 1),
(9, 4, 50, 89.00, 2),
(10, 5, 29, 495.00, 1),
(11, 6, 4, 165.00, 2),
(12, 6, 16, 115.00, 3),
(13, 6, 41, 55.00, 2),
(14, 7, 27, 395.00, 1),
(15, 7, 6, 120.00, 2),
(16, 8, 42, 120.00, 2),
(17, 9, 14, 175.00, 2),
(18, 9, 3, 220.00, 1),
(19, 9, 9, 210.00, 1),
(20, 10, 46, 225.00, 1),
(21, 11, 31, 220.00, 2),
(22, 11, 5, 165.00, 1),
(23, 11, 35, 32.00, 4),
(24, 12, 7, 150.00, 2),
(25, 12, 17, 290.00, 1),
(26, 13, 25, 230.00, 2),
(27, 14, 40, 185.00, 1),
(28, 14, 11, 185.00, 1),
(29, 14, 43, 185.00, 1),
(30, 15, 30, 190.00, 2),
(31, 16, 10, 245.00, 1),
(32, 16, 37, 285.00, 1),
(33, 16, 15, 99.00, 2),
(34, 17, 22, 599.00, 1),
(35, 17, 12, 175.00, 1),
(36, 18, 49, 375.00, 1),
(37, 19, 19, 235.00, 2),
(38, 19, 36, 130.00, 1),
(39, 19, 26, 195.00, 1),
(40, 20, 38, 195.00, 2);

-- --------------------------------------------------------

--
-- Table structure for table `shippers`
--

CREATE TABLE `shippers` (
  `shipper_id` int(11) NOT NULL,
  `shipper_name` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shippers`
--

INSERT INTO `shippers` (`shipper_id`, `shipper_name`, `phone`) VALUES
(1, 'LBC Express', '(02) 8858-5999'),
(2, 'J&T Express Philippines', '(02) 8911-1888'),
(3, 'Lalamove Logistics', '(02) 8888-5252'),
(4, 'GrabExpress Delivery', '(02) 8883-7100'),
(5, '2GO Express', '(02) 8779-9222'),
(6, 'Flash Express PH', '(02) 8539-4002');

-- --------------------------------------------------------

--
-- Table structure for table `shipping`
--

CREATE TABLE `shipping` (
  `shipping_id` int(11) NOT NULL,
  `shipper_id` int(11) NOT NULL,
  `shipping_date` date NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `location_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shipping`
--

INSERT INTO `shipping` (`shipping_id`, `shipper_id`, `shipping_date`, `supplier_id`, `location_id`) VALUES
(1, 1, '2026-10-25', 1, 1),
(2, 3, '2026-10-26', 2, 2),
(3, 4, '2026-10-27', 3, 3),
(4, 5, '2026-10-28', 4, 4),
(5, 2, '2026-10-29', 5, 5),
(6, 6, '2026-11-02', 6, 1),
(7, 3, '2026-11-05', 7, 2),
(8, 1, '2026-11-10', 1, 4),
(9, 5, '2026-11-14', 4, 3),
(10, 2, '2026-11-19', 3, 5);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `supplier_id` int(11) NOT NULL,
  `supplier_name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`supplier_id`, `supplier_name`, `address`, `phone`) VALUES
(1, 'Benguet Highland Fresh Farms', 'Km. 5 Pico, La Trinidad, Benguet', '(074) 422-1101'),
(2, 'Laguna Valley Dairy Co.', 'National Highway, Calamba, Laguna', '(049) 545-2202'),
(3, 'Bulacan Prime Meats & Poultry', 'McArthur Highway, Guiguinto, Bulacan', '(044) 794-3303'),
(4, 'General Santos Marine Harvest', 'Tambler Fish Port Complex, General Santos City', '(083) 552-4404'),
(5, 'Metro Cold-Chain Foods Corp.', 'North Bay Boulevard, Navotas City', '(02) 8281-5505'),
(6, 'Manila Artisan Bakers & Poultry', '88 Shaw Boulevard, Mandaluyong City', '(02) 8531-6606'),
(7, 'Pasig Home & Personal Care Depot', 'C. Raymundo Avenue, Rosario, Pasig City', '(02) 8641-7707');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD KEY `location_id` (`location_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`location_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`receipt_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `sales_items`
--
ALTER TABLE `sales_items`
  ADD PRIMARY KEY (`sales_items_id`),
  ADD KEY `receipt_id` (`receipt_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `shippers`
--
ALTER TABLE `shippers`
  ADD PRIMARY KEY (`shipper_id`);

--
-- Indexes for table `shipping`
--
ALTER TABLE `shipping`
  ADD PRIMARY KEY (`shipping_id`),
  ADD KEY `shipper_id` (`shipper_id`,`supplier_id`),
  ADD KEY `location_id` (`location_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplier_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `location_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `receipt_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `sales_items`
--
ALTER TABLE `sales_items`
  MODIFY `sales_items_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `shippers`
--
ALTER TABLE `shippers`
  MODIFY `shipper_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `shipping`
--
ALTER TABLE `shipping`
  MODIFY `shipping_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_ibfk_2` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`) ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `product_categories` (`category_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON UPDATE CASCADE;

--
-- Constraints for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `product_categories_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON UPDATE CASCADE;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`) ON UPDATE CASCADE;

--
-- Constraints for table `sales_items`
--
ALTER TABLE `sales_items`
  ADD CONSTRAINT `sales_items_ibfk_1` FOREIGN KEY (`receipt_id`) REFERENCES `sales` (`receipt_id`),
  ADD CONSTRAINT `sales_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `shipping`
--
ALTER TABLE `shipping`
  ADD CONSTRAINT `shipping_ibfk_1` FOREIGN KEY (`shipper_id`) REFERENCES `shippers` (`shipper_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipping_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipping_ibfk_3` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
