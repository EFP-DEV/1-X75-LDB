CREATE TABLE `employee` (
    `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `firstname` VARCHAR(50) NOT NULL,
    `lastname` VARCHAR(50),
    `role` VARCHAR(100) NOT NULL,
    `department` VARCHAR(50)
);
