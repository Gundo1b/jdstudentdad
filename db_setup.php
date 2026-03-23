<?php
// Database Setup Script - Ensures all required tables exist

// We use the $pdo object from db_config.php
if (!isset($pdo)) {
    require_once 'db_config.php';
}

try {
    // 1. Learning Goals Table
    $pdo->exec("CREATE TABLE IF NOT EXISTS learning_goals (
        id INT(11) NOT NULL AUTO_INCREMENT,
        tutor_id INT(11) DEFAULT NULL,
        student_id INT(11) NOT NULL,
        title VARCHAR(255) NOT NULL,
        goal_details TEXT DEFAULT NULL,
        target_date DATE DEFAULT NULL,
        status ENUM('Not Started','In Progress','Completed') NOT NULL DEFAULT 'Not Started',
        progress_percent TINYINT UNSIGNED NOT NULL DEFAULT 0,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        PRIMARY KEY (id),
        KEY idx_learning_goals_tutor (tutor_id),
        KEY idx_learning_goals_student (student_id),
        CONSTRAINT fk_learning_goals_tutor FOREIGN KEY (tutor_id) REFERENCES tutors(id) ON DELETE CASCADE,
        CONSTRAINT fk_learning_goals_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

    // Ensure tutor_id is nullable if table already exists
    $pdo->exec("ALTER TABLE learning_goals MODIFY tutor_id INT(11) DEFAULT NULL");

    // 2. Tutor Notes Table
    $pdo->exec("CREATE TABLE IF NOT EXISTS tutor_notes (
        id INT(11) NOT NULL AUTO_INCREMENT,
        tutor_id INT(11) NOT NULL,
        student_id INT(11) DEFAULT NULL,
        title VARCHAR(255) NOT NULL,
        note_body TEXT NOT NULL,
        note_date DATE NOT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        PRIMARY KEY (id),
        KEY idx_tutor_notes_tutor (tutor_id),
        KEY idx_tutor_notes_student (student_id),
        CONSTRAINT fk_tutor_notes_tutor FOREIGN KEY (tutor_id) REFERENCES tutors(id) ON DELETE CASCADE,
        CONSTRAINT fk_tutor_notes_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE SET NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

    // 3. Uploaded Documents Table
    $pdo->exec("CREATE TABLE IF NOT EXISTS tutor_uploaded_documents (
        id INT(11) NOT NULL AUTO_INCREMENT,
        tutor_id INT(11) NOT NULL,
        student_id INT(11) DEFAULT NULL,
        document_title VARCHAR(255) NOT NULL,
        original_filename VARCHAR(255) NOT NULL,
        stored_filename VARCHAR(255) NOT NULL,
        file_path VARCHAR(500) NOT NULL,
        file_size INT(11) NOT NULL DEFAULT 0,
        uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (id),
        KEY idx_uploaded_documents_tutor (tutor_id),
        KEY idx_uploaded_documents_student (student_id),
        CONSTRAINT fk_uploaded_documents_tutor FOREIGN KEY (tutor_id) REFERENCES tutors(id) ON DELETE CASCADE,
        CONSTRAINT fk_uploaded_documents_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE SET NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

    // 4. Document Shares Table
    $pdo->exec("CREATE TABLE IF NOT EXISTS tutor_document_shares (
        id INT(11) NOT NULL AUTO_INCREMENT,
        document_id INT(11) NOT NULL,
        tutor_id INT(11) NOT NULL,
        recipient_type ENUM('student','admin') NOT NULL,
        student_id INT(11) DEFAULT NULL,
        shared_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (id),
        KEY idx_document_shares_document (document_id),
        KEY idx_document_shares_tutor (tutor_id),
        KEY idx_document_shares_student (student_id),
        CONSTRAINT fk_document_shares_document FOREIGN KEY (document_id) REFERENCES tutor_uploaded_documents(id) ON DELETE CASCADE,
        CONSTRAINT fk_document_shares_tutor FOREIGN KEY (tutor_id) REFERENCES tutors(id) ON DELETE CASCADE,
        CONSTRAINT fk_document_shares_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE SET NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

    // 5. Student Personal To-Do List (Planner)
    $pdo->exec("CREATE TABLE IF NOT EXISTS student_todo_list (
        id INT(11) NOT NULL AUTO_INCREMENT,
        student_id INT(11) NOT NULL,
        task_name VARCHAR(255) NOT NULL,
        is_completed TINYINT(1) NOT NULL DEFAULT 0,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (id),
        KEY idx_todo_student (student_id),
        CONSTRAINT fk_todo_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

} catch (PDOException $e) {
    // Silence error or log it - we don't want to break the app if tables already exist and something else is wrong
    // error_log("DB Setup Error: " . $e->getMessage());
}
?>
