<?php
session_start();
require_once 'db_config.php';

if (!isset($_SESSION['logged_in'])) {
    header("Location: login.php");
    exit;
}

$student_id = $_SESSION['user_id'];
$email = $_SESSION['email'];
$success_msg = '';
$error_msg = '';

// Handle Password Update
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['update_password'])) {
    $current_password = $_POST['current_password'];
    $new_password = $_POST['new_password'];
    $confirm_password = $_POST['confirm_password'];

    // 1. Verify current password
    $stmt = $pdo->prepare("SELECT password_hash FROM login_accounts WHERE email = ?");
    $stmt->execute([$email]);
    $user = $stmt->fetch();

    if ($user && password_verify($current_password, $user['password_hash'])) {
        if ($new_password === $confirm_password) {
            if (strlen($new_password) >= 6) {
                $new_hash = password_hash($new_password, PASSWORD_DEFAULT);
                $stmt = $pdo->prepare("UPDATE login_accounts SET password_hash = ? WHERE email = ?");
                $stmt->execute([$new_hash, $email]);
                $success_msg = "Password updated successfully!";
            } else {
                $error_msg = "New password must be at least 6 characters long.";
            }
        } else {
            $error_msg = "New passwords do not match.";
        }
    } else {
        $error_msg = "Current password is incorrect.";
    }
}

// Fetch Full Student Data
$stmt = $pdo->prepare("
    SELECT s.*, g.name as grade_name, c.class_name 
    FROM students s
    LEFT JOIN grades g ON s.grade_id = g.id
    LEFT JOIN classes c ON s.class_id = c.id
    WHERE s.id = ?
");
$stmt->execute([$student_id]);
$student = $stmt->fetch();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .profile-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 1.5rem;
        }
        @media (min-width: 992px) {
            .profile-grid {
                grid-template-columns: 1fr 2fr;
            }
        }
        .profile-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            padding: 2rem;
            text-align: center;
        }
        .profile-avatar {
            width: 120px;
            height: 120px;
            background: #f8f9fc;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            color: var(--primary-color);
            border: 4px solid #e3e6f0;
        }
        .profile-avatar i {
            font-size: 4rem;
        }
        .profile-card h3 {
            margin-bottom: 0.5rem;
            color: var(--dark-color);
        }
        .profile-card p {
            color: var(--secondary-color);
            font-size: 0.9rem;
            margin-bottom: 1.5rem;
        }
        .info-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            overflow: hidden;
            margin-bottom: 1.5rem;
        }
        .info-header {
            background: #f8f9fc;
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #e3e6f0;
            font-weight: 700;
            color: var(--primary-color);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .info-body {
            padding: 1.5rem;
        }
        .info-row {
            display: flex;
            margin-bottom: 1rem;
            border-bottom: 1px solid #f1f3f9;
            padding-bottom: 0.5rem;
        }
        .info-label {
            width: 150px;
            font-weight: 700;
            color: var(--secondary-color);
            font-size: 0.9rem;
        }
        .info-value {
            flex: 1;
            color: var(--dark-color);
            font-size: 0.9rem;
        }
        .password-form .form-group {
            margin-bottom: 1.2rem;
        }
        .password-form label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            font-size: 0.85rem;
            color: var(--dark-color);
        }
        .password-form input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #d1d3e2;
            border-radius: 5px;
            outline: none;
            transition: border-color 0.3s;
        }
        .password-form input:focus {
            border-color: var(--primary-color);
        }
        .btn-update {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 5px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-update:hover {
            background: #2e59d9;
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="logo">
                <h2>JD Tutoring</h2>
            </div>
            <nav>
                <ul>
                    <li><a href="index.php"><i class="fas fa-home"></i> Dashboard</a></li>
                    <li><a href="schedule.php"><i class="fas fa-calendar-alt"></i> My Schedule</a></li>
                    <li><a href="homework.php"><i class="fas fa-book"></i> Homework</a></li>
                    <li><a href="planner.php"><i class="fas fa-tasks"></i> Study Planner</a></li>
                    <li><a href="timer.php"><i class="fas fa-stopwatch"></i> Focus Timer</a></li>
                    <li><a href="progress.php"><i class="fas fa-chart-line"></i> Progress</a></li>
                    <li><a href="goals.php"><i class="fas fa-bullseye"></i> My Goals</a></li>
                    <li><a href="resources.php"><i class="fas fa-folder-open"></i> Resources</a></li>
                    <li><a href="notes.php"><i class="fas fa-sticky-note"></i> Lesson Notes</a></li>
                    <li><a href="messages.php"><i class="fas fa-envelope"></i> Messages</a></li>
                    <li class="active"><a href="profile.php"><i class="fas fa-user"></i> Profile</a></li>
                </ul>
            </nav>
            <div class="logout">
                <a href="logout.php"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </aside>

        <!-- Main Content -->
        <main class="main-content">
            <header class="top-bar">
                <div class="page-title">
                    <h2 style="color: var(--primary-color);">My Profile</h2>
                </div>
            </header>

            <?php if ($success_msg): ?>
                <div class="alert alert-success"><?php echo $success_msg; ?></div>
            <?php endif; ?>
            <?php if ($error_msg): ?>
                <div class="alert alert-error"><?php echo $error_msg; ?></div>
            <?php endif; ?>

            <div class="profile-grid">
                <!-- Left: Profile Summary & Basic Info -->
                <div class="summary-pane">
                    <div class="profile-card">
                        <div class="profile-avatar">
                            <i class="fas fa-user"></i>
                        </div>
                        <h3><?php echo $student['first_name'] . ' ' . $student['last_name']; ?></h3>
                        <p><?php echo $student['grade_name'] ?: 'N/A'; ?> - <?php echo $student['program'] ?: 'General Program'; ?></p>
                    </div>

                    <div class="info-card" style="margin-top: 1.5rem;">
                        <div class="info-header"><i class="fas fa-info-circle"></i> Contact Information</div>
                        <div class="info-body">
                            <div class="info-row">
                                <span class="info-label">Email:</span>
                                <span class="info-value"><?php echo $student['email']; ?></span>
                            </div>
                            <div class="info-row">
                                <span class="info-label">Phone:</span>
                                <span class="info-value"><?php echo $student['phone']; ?></span>
                            </div>
                            <div class="info-row" style="border-bottom: none;">
                                <span class="info-label">Address:</span>
                                <span class="info-value"><?php echo $student['physical_address'] ?: 'Not provided'; ?></span>
                            </div>
                            <p style="font-size: 0.75rem; color: var(--secondary-color); margin-top: 1rem; font-style: italic;">
                                Note: Please contact administration to update your personal information.
                            </p>
                        </div>
                    </div>
                </div>

                <!-- Right: Detailed Info & Security -->
                <div class="details-pane">
                    <!-- Change Password -->
                    <div class="info-card">
                        <div class="info-header"><i class="fas fa-shield-alt"></i> Security - Change Password</div>
                        <div class="info-body">
                            <form method="POST" class="password-form">
                                <div class="form-group">
                                    <label>Current Password</label>
                                    <input type="password" name="current_password" required>
                                </div>
                                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                                    <div class="form-group">
                                        <label>New Password</label>
                                        <input type="password" name="new_password" required>
                                    </div>
                                    <div class="form-group">
                                        <label>Confirm New Password</label>
                                        <input type="password" name="confirm_password" required>
                                    </div>
                                </div>
                                <button type="submit" name="update_password" class="btn-update">Change Password</button>
                            </form>
                        </div>
                    </div>

                    <!-- Next of Kin -->
                    <div class="info-card">
                        <div class="info-header"><i class="fas fa-users"></i> Next of Kin Information</div>
                        <div class="info-body">
                            <div class="info-row">
                                <span class="info-label">Contact Person:</span>
                                <span class="info-value"><?php echo $student['kin1_name'] . ' ' . $student['kin1_surname']; ?> (<?php echo $student['kin1_relation']; ?>)</span>
                            </div>
                            <div class="info-row">
                                <span class="info-label">Phone:</span>
                                <span class="info-value"><?php echo $student['kin1_personal_contact']; ?></span>
                            </div>
                            <div class="info-row" style="border-bottom: none;">
                                <span class="info-label">Email:</span>
                                <span class="info-value"><?php echo $student['kin1_email']; ?></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
