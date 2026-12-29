-- Lab equipment loan databases
CREATE DATABASE IF NOT EXISTS lab_loan
     CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lab_loan;
CREATE TABLE categories (
     id INT AUTO_INCREMENT PRIMARY KEY,
     name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;
-- 1:M: one category, many items
CREATE TABLE equipment (
     id INT AUTO_INCREMENT PRIMARY KEY,
     category_id INT NOT NULL,
     code VARCHAR(20) NOT NULL UNIQUE,
     name VARCHAR(100) NOT NULL,
     quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
     FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE RESTRICT
) ENGINE=InnoDB;
-- stays NULL until returned
CREATE TABLE loans (
     id INT AUTO_INCREMENT PRIMARY KEY,
     borrower_name VARCHAR(100) NOT NULL,
     loan_date DATE NOT NULL,
     returned_at DATETIME NULL
) ENGINE=InnoDB;
-- M:N: junction table
CREATE TABLE loan_items (
    loan_id INT NOT NULL,
    equipment_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (loan_id, equipment_id),
    FOREIGN KEY (loan_id) REFERENCES loans (id) ON DELETE CASCADE,
    FOREIGN KEY (equipment_id) REFERENCES equipment (id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE maintenance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipment_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    notes TEXT,
    cost DECIMAL(8,2) NOT NULL DEFAULT 0.00 CHECK (cost >= 0),
    FOREIGN KEY (equipment_id) REFERENCES equipment (id) ON DELETE RESTRICT
) ENGINE = InnoDB;