<?php
session_start();
require_once 'db_config.php';

if (!isset($_SESSION['logged_in'])) {
    header('Location: login.php');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $student_id = $_SESSION['user_id'];
    $code = strtoupper(trim($_POST['attendance_code']));

    if (empty($code)) {
        $_SESSION['attendance_msg'] = ['type' => 'error', 'text' => 'Please enter an attendance code.'];
        header("Location: index.php");
        exit;
    }

    // 1. Check if the code exists and is active
    // We also join with subjects to show a better error/success message
    $stmt = $pdo->prepare("
        SELECT c.id, c.expires_at, c.is_active, c.subject_id, s.subject_name 
        FROM tutor_attendance_codes c
        JOIN subjects s ON c.subject_id = s.id
        WHERE c.attendance_code = ? AND c.is_active = 1
    ");
    $stmt->execute([$code]);
    $attendance_code = $stmt->fetch();

    if (!$attendance_code) {
        $_SESSION['attendance_msg'] = ['type' => 'error', 'text' => 'Invalid or inactive attendance code.'];
    } else {
        $code_id = $attendance_code['id'];
        $subject_id = $attendance_code['subject_id'];
        $subject_name = $attendance_code['subject_name'];

        // 2. Check if the student is actually enrolled in this subject
        $stmt = $pdo->prepare("SELECT id FROM student_subjects WHERE student_id = ? AND subject_id = ?");
        $stmt->execute([$student_id, $subject_id]);
        $is_enrolled = $stmt->fetch();

        if (!$is_enrolled) {
            $_SESSION['attendance_msg'] = ['type' => 'error', 'text' => "You are not enrolled in $subject_name."];
        } 
        // 3. Check for expiration
        elseif ($attendance_code['expires_at'] && strtotime($attendance_code['expires_at']) < time()) {
            $_SESSION['attendance_msg'] = ['type' => 'error', 'text' => 'This attendance code has expired.'];
        } 
        else {
            // 4. Check if already submitted (Duplicate Check)
            $stmt = $pdo->prepare("SELECT id FROM tutor_attendance_submissions WHERE code_id = ? AND student_id = ?");
            $stmt->execute([$code_id, $student_id]);
            
            if ($stmt->fetch()) {
                $_SESSION['attendance_msg'] = ['type' => 'warning', 'text' => "You have already marked attendance for $subject_name today."];
            } else {
                // 5. Mark Attendance
                try {
                    $pdo->beginTransaction();
                    
                    // Log the specific session submission
                    $stmt = $pdo->prepare("INSERT INTO tutor_attendance_submissions (code_id, student_id) VALUES (?, ?)");
                    $stmt->execute([$code_id, $student_id]);
                    
                    // Update general attendance record for the day
                    $stmt = $pdo->prepare("
                        INSERT INTO student_attendance (student_id, attendance_date, status) 
                        VALUES (?, CURDATE(), 'Present') 
                        ON DUPLICATE KEY UPDATE status = 'Present'
                    ");
                    $stmt->execute([$student_id]);
                    
                    $pdo->commit();
                    $_SESSION['attendance_msg'] = ['type' => 'success', 'text' => "Attendance for $subject_name marked successfully!"];
                } catch (Exception $e) {
                    $pdo->rollBack();
                    $_SESSION['attendance_msg'] = ['type' => 'error', 'text' => 'Database error. Please try again later.'];
                }
            }
        }
    }
    
    header("Location: index.php");
    exit;
}
?>
