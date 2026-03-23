-- SQL Schema for New Student Features
-- Created for JD Tutoring Student Hub

-- 1. Student Personal To-Do List (Personal Study Planner)
-- Used by planner.php
CREATE TABLE IF NOT EXISTS `student_todo_list` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `student_id` INT(11) NOT NULL,
    `task_name` VARCHAR(255) NOT NULL,
    `is_completed` TINYINT(1) NOT NULL DEFAULT 0,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_todo_student` (`student_id`),
    CONSTRAINT `fk_todo_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Learning Goals Table (My Goals)
-- Updated to allow student-created goals (nullable tutor_id)
-- Used by goals.php
CREATE TABLE IF NOT EXISTS `learning_goals` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `tutor_id` INT(11) DEFAULT NULL,
    `student_id` INT(11) NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `goal_details` TEXT DEFAULT NULL,
    `target_date` DATE DEFAULT NULL,
    `status` ENUM('Not Started','In Progress','Completed') NOT NULL DEFAULT 'Not Started',
    `progress_percent` TINYINT UNSIGNED NOT NULL DEFAULT 0,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_learning_goals_tutor` (`tutor_id`),
    KEY `idx_learning_goals_student` (`student_id`),
    CONSTRAINT `fk_learning_goals_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_learning_goals_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Note: In existing databases, run this if tutor_id is not already nullable:
-- ALTER TABLE learning_goals MODIFY tutor_id INT(11) DEFAULT NULL;
