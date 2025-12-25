-- -----------------------------------------------------
-- ডাটাবেস তৈরি: `shonchoy_db`
-- -----------------------------------------------------
CREATE DATABASE IF NOT EXISTS `shonchoy_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `shonchoy_db`;

-- -----------------------------------------------------
-- টেবিল তৈরি: `users`
-- ইউজারদের তথ্য সংরক্ষণের জন্য
-- -----------------------------------------------------
CREATE TABLE `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NOT NULL UNIQUE,
  `password_hash` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- টেবিল তৈরি: `groups`
-- সঞ্চয়ের গ্রুপগুলোর তথ্য সংরক্ষণের জন্য
-- -----------------------------------------------------
CREATE TABLE `groups` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `group_name` VARCHAR(150) NOT NULL,
  `admin_id` INT NOT NULL,
  `monthly_amount` DECIMAL(10, 2) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`admin_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- টেবিল তৈরি: `group_members`
-- কোন গ্রুপে কারা সদস্য, তার তথ্য সংরক্ষণের জন্য
-- -----------------------------------------------------
CREATE TABLE `group_members` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `group_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `joined_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`group_id`) REFERENCES `groups`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  -- একই ইউজার একই গ্রুপে দুইবার যোগ দিতে পারবে না
  UNIQUE KEY `unique_group_user` (`group_id`, `user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- টেবিল তৈরি: `transactions`
-- সব আদায়-প্রদানের হিসাব রাখার জন্য
-- -----------------------------------------------------
CREATE TABLE `transactions` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `group_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `amount` DECIMAL(10, 2) NOT NULL,
  `payment_month` VARCHAR(20) NOT NULL, -- যেমন: 'May'
  `payment_year` INT NOT NULL, -- যেমন: 2024
  `paid_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`group_id`) REFERENCES `groups`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- -----------------------------------------------------
-- নমুনা ডাটা ইনসার্ট (Sample Data Insert)
-- -----------------------------------------------------

-- `users` টেবিলে কিছু ইউজার যোগ করা হলো
-- পাসওয়ার্ড হিসেবে সবার "123456" হ্যাশ করা হয়েছে
INSERT INTO `users` (`name`, `email`, `password_hash`) VALUES
('রহিম উদ্দিন', 'rahim@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('করিম মিয়া', 'karim@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('সালমান খান', 'salman@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('জাকির হোসেন', 'zakir@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('সাকিব আল হাসান', 'sakib@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('মোস্তফা কামাল', 'mostofa@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

-- `groups` টেবিলে দুটি গ্রুপ তৈরি করা হলো
-- রহিম (id=1) হলেন প্রথম গ্রুপের অ্যাডমিন
-- করিম (id=2) হলেন দ্বিতীয় গ্রুপের অ্যাডমিন
INSERT INTO `groups` (`group_name`, `admin_id`, `monthly_amount`) VALUES
('বন্ধুদের ট্রিপ ফান্ড', 1, 2000.00),
('বাড়ি ভাড়া সঞ্চয়', 2, 5000.00);

-- `group_members` টেবিলে সদস্যদের যোগ করা হলো
-- প্রথম গ্রুপে (id=1) ৬ জন সদস্য
INSERT INTO `group_members` (`group_id`, `user_id`) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6);
-- দ্বিতীয় গ্রুপে (id=2) ৩ জন সদস্য
INSERT INTO `group_members` (`group_id`, `user_id`) VALUES
(2, 2), (2, 3), (2, 4);


-- `transactions` টেবিলে কিছু ট্রানজেকশন যোগ করা হলো
-- প্রথম গ্রুপের (id=1) মে মাসের (2024) হিসাব
-- লক্ষ্য করুন, সাকিব (id=5) মে মাসের টাকা দেয়নি
INSERT INTO `transactions` (`group_id`, `user_id`, `amount`, `payment_month`, `payment_year`) VALUES
(1, 1, 2000.00, 'May', 2024),
(1, 2, 2000.00, 'May', 2024),
(1, 3, 2000.00, 'May', 2024),
(1, 4, 2000.00, 'May', 2024),
(1, 6, 2000.00, 'May', 2024);

-- প্রথম গ্রুপের এপ্রিল মাসের (2024) হিসাব (সবাই দিয়েছিল)
INSERT INTO `transactions` (`group_id`, `user_id`, `amount`, `payment_month`, `payment_year`) VALUES
(1, 1, 2000.00, 'April', 2024),
(1, 2, 2000.00, 'April', 2024),
(1, 3, 2000.00, 'April', 2024),
(1, 4, 2000.00, 'April', 2024),
(1, 5, 2000.00, 'April', 2024),
(1, 6, 2000.00, 'April', 2024);

-- দ্বিতীয় গ্রুপের (id=2) মে মাসের (2024) হিসাব
INSERT INTO `transactions` (`group_id`, `user_id`, `amount`, `payment_month`, `payment_year`) VALUES
(2, 2, 5000.00, 'May', 2024),
(2, 3, 5000.00, 'May', 2024),
(2, 4, 5000.00, 'May', 2024);