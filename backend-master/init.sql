CREATE DATABASE IF NOT EXISTS dcoffee_db;
USE dcoffee_db;

-- Create Roles table to allow initial data insertion
-- TypeORM will synchronize the rest of the attributes/tables when the app starts.
CREATE TABLE IF NOT EXISTS `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updated` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT IGNORE INTO `role` (`id`, `name`) VALUES 
(1, 'Admin'),
(2, 'Employee'),
(3, 'Manager');

-- Create generic user table structure if needed for first login
CREATE TABLE IF NOT EXISTS `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `full_name` varchar(255) NOT NULL DEFAULT '',
  `password` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL DEFAULT 'noimage.png',
  `tel` varchar(255) NOT NULL DEFAULT '0999999999',
  `timeWork` int NOT NULL DEFAULT '0',
  `bankAcc` varchar(255) NOT NULL DEFAULT '0999999999',
  `created` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updated` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `user_roles_role` (
  `userId` int NOT NULL,
  `roleId` int NOT NULL,
  PRIMARY KEY (`userId`,`roleId`),
  KEY `IDX_5f9286eb4b2bfbbe5f4f63c180` (`userId`),
  KEY `IDX_4be2f7adf862607ea0ba2f2ff8` (`roleId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Optional: Insert a default admin user if one doesn't exist
-- password: 'password' equivalent in bcrypt, or let them register through the app.
-- We'll leave it simple so they can register, or we can add a simple default user.
