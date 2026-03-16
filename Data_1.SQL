create database marketplace_db;

CREATE TABLE `Users`(
    `user_id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `created_at` DATETIME NOT NULL,
    `created_by` VARCHAR(255) NOT NULL,
    `updated_at` DATETIME NOT NULL,
    `updated_by` VARCHAR(255) NOT NULL
);
CREATE TABLE `Product_Category`(
    `category_id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `category_name` VARCHAR(255) NOT NULL,
    `created_at` DATETIME NOT NULL,
    `created_by` VARCHAR(255) NOT NULL,
    `updated_at` DATETIME NOT NULL,
    `updated_by` VARCHAR(255) NOT NULL
);
CREATE TABLE `Products`(
    `product_id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `product_name` VARCHAR(255) NOT NULL,
    `price` INT NOT NULL,
    `stock` INT NOT NULL,
    `user_id` INT NOT NULL,
    `category_id` INT NULL,
    `created_at` DATETIME NOT NULL,
    `created_by` VARCHAR(255) NOT NULL,
    `updated_at` DATETIME NOT NULL,
    `updated_by` VARCHAR(255) NOT NULL
);
CREATE TABLE `User_Profile`(
    `profile_id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `bio` TEXT NOT NULL
);
ALTER TABLE
    `User_Profile` ADD CONSTRAINT `user_profile_profile_id_foreign` FOREIGN KEY(`profile_id`) REFERENCES `Users`(`user_id`);
ALTER TABLE
    `Products` ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY(`category_id`) REFERENCES `Product_Category`(`category_id`);
ALTER TABLE
    `Products` ADD CONSTRAINT `products_user_id_foreign` FOREIGN KEY(`user_id`) REFERENCES `Users`(`user_id`);
