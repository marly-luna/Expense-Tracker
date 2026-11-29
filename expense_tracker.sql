-- ============================================================
--  Expense Tracker Database Setup
--  Run this entire file in phpMyAdmin → SQL tab → Go
-- ============================================================

CREATE DATABASE IF NOT EXISTS `expense_tracker`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE `expense_tracker`;

-- ── Settings ──────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS `settings` (
  `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `setting_key`   VARCHAR(100) NOT NULL,
  `setting_value` TEXT,
  `updated_at`    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_key` (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `settings` (`setting_key`, `setting_value`) VALUES
  ('currency',      '₱'),
  ('currencyName',  'PHP'),
  ('name',          ''),
  ('savingsTarget', '0')
ON DUPLICATE KEY UPDATE `setting_value` = VALUES(`setting_value`);

-- ── Categories ────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS `categories` (
  `id`         VARCHAR(50)  NOT NULL,
  `emoji`      VARCHAR(10)  NOT NULL DEFAULT '📦',
  `name`       VARCHAR(100) NOT NULL,
  `color`      VARCHAR(20)  NOT NULL DEFAULT '#94a3b8',
  `sort_order` INT UNSIGNED NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `categories` (`id`, `emoji`, `name`, `color`, `sort_order`) VALUES
  ('food',          '🍔', 'Food & Drinks',     '#ff6b4a', 1),
  ('transport',     '🚗', 'Transport',         '#4da6ff', 2),
  ('rent',          '🏠', 'Rent & Housing',    '#a78bfa', 3),
  ('entertainment', '🎬', 'Entertainment',     '#f472b6', 4),
  ('bills',         '💡', 'Bills & Utilities', '#fbbf24', 5),
  ('shopping',      '🛍️',  'Shopping',          '#34d399', 6),
  ('health',        '🏥', 'Health',            '#f87171', 7),
  ('education',     '📚', 'Education',         '#60a5fa', 8),
  ('savings',       '💰', 'Savings',           '#22d398', 9),
  ('other',         '💼', 'Other',             '#94a3b8', 10)
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`);

-- ── Transactions ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS `transactions` (
  `id`          VARCHAR(20)              NOT NULL,
  `type`        ENUM('income','expense') NOT NULL,
  `amount`      DECIMAL(15,2)            NOT NULL,
  `description` VARCHAR(255)             NOT NULL DEFAULT '',
  `category`    VARCHAR(50)              DEFAULT NULL,
  `date`        DATE                     NOT NULL,
  `method`      VARCHAR(50)              DEFAULT 'Cash',
  `notes`       TEXT,
  `created_at`  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_date`     (`date`),
  KEY `idx_type`     (`type`),
  KEY `idx_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ── Goals ─────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS `goals` (
  `id`          VARCHAR(20)   NOT NULL,
  `name`        VARCHAR(100)  NOT NULL,
  `emoji`       VARCHAR(10)   NOT NULL DEFAULT '🎯',
  `target`      DECIMAL(15,2) NOT NULL,
  `current`     DECIMAL(15,2) NOT NULL DEFAULT 0.00,
  `color`       VARCHAR(20)   NOT NULL DEFAULT '#7c5cfc',
  `target_date` DATE          DEFAULT NULL,
  `created_at`  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ── Budgets ───────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS `budgets` (
  `category_id`   VARCHAR(50)   NOT NULL,
  `monthly_limit` DECIMAL(15,2) NOT NULL,
  `updated_at`    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
