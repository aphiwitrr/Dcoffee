-- Initial Data for Dcoffee System (seed.sql)

-- 1. Insert Branches
INSERT IGNORE INTO `branch` (`id`, `name`, `address`, `email`, `tel`, `openDate`, `created`, `updated`) VALUES
(1, 'สาขาหลัก (Main Branch)', '123 ถ.สุขุมวิท กรุงเทพฯ', 'main@dcoffee.com', '021111111', '2020-01-01', NOW(), NOW()),
(2, 'สาขาที่ 2 (Branch 2)', '456 ถ.สีลม กรุงเทพฯ', 'branch2@dcoffee.com', '022222222', '2021-06-15', NOW(), NOW());

-- 2. Insert Roles
INSERT IGNORE INTO `role` (`id`, `name`, `created`, `updated`) VALUES
(1, 'Admin', NOW(), NOW()),
(2, 'Manager', NOW(), NOW()),
(3, 'Employee', NOW(), NOW());

-- 3. Insert initial Admin User
-- NOTE: Password mock is based on bcrypt hash for 'password'
INSERT IGNORE INTO `user` (`id`, `email`, `full_name`, `password`, `gender`, `image`, `tel`, `timeWork`, `bankAcc`, `created`, `updated`, `branchId`) VALUES
(1, 'admin@admin.com', 'System Administrator', '$2b$10$wE0pIfp5r4vR.U6d5l3n3.S7VJwL.VqS6i9v7B7gkVz1Nf6tL7e7m', 'Other', 'noimage.png', '0999999999', 0, '0999999999', NOW(), NOW(), 1);

-- Assign Admin Role to Admin User
INSERT IGNORE INTO `user_roles_role` (`userId`, `roleId`) VALUES (1, 1);

-- 4. Insert Types (Categories)
INSERT IGNORE INTO `type` (`id`, `name`, `created`, `updated`) VALUES
(1, 'Hot Drink', NOW(), NOW()),
(2, 'Cold Drink', NOW(), NOW()),
(3, 'Frappe', NOW(), NOW()),
(4, 'Bakery', NOW(), NOW()),
(5, 'Food', NOW(), NOW());

-- 5. Insert Products
INSERT IGNORE INTO `product` (`id`, `name`, `price`, `image`, `created`, `updated`, `typeId`) VALUES
(1, 'Espresso (Hot)', 45, 'noimage.png', NOW(), NOW(), 1),
(2, 'Americano (Cold)', 50, 'noimage.png', NOW(), NOW(), 2),
(3, 'Latte (Cold)', 60, 'noimage.png', NOW(), NOW(), 2),
(4, 'Mocha (Frappe)', 70, 'noimage.png', NOW(), NOW(), 3),
(5, 'Chocolate Cake', 80, 'noimage.png', NOW(), NOW(), 4),
(6, 'Sandwich', 65, 'noimage.png', NOW(), NOW(), 5);

-- 6. Insert Promotions
INSERT IGNORE INTO `promotion` (`id`, `name`, `condition`, `percentDiscount`, `priceDiscount`, `minQty`, `minPrice`, `start_date`, `end_date`, `image`, `member`) VALUES
(1, 'Buy 1 Get 1 Free', 'Buy any drink', 0, 0, 2, 0, '2024-01-01', '2024-12-31', 'noimage.png', 0),
(2, 'Member Discount 10%', 'For Members', 10, 0, 0, 0, '2024-01-01', '2024-12-31', 'noimage.png', 1);
