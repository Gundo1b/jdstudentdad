<?php
session_start();
require_once 'db_config.php';

if (!isset($_SESSION['logged_in'])) {
    header("Location: login.php");
    exit;
}

$student_id = $_SESSION['user_id'];

// Fetch Student Name
$stmt = $pdo->prepare("SELECT first_name, last_name FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$student = $stmt->fetch();

// Fetch Announcements for this student:
// 1. General student announcements (recipient_id IS NULL)
// 2. Targeted announcements (recipient_id = student_id)
$stmt = $pdo->prepare("
    SELECT * FROM announcements 
    WHERE target_type = 'student' AND (recipient_id IS NULL OR recipient_id = ?)
    ORDER BY created_at DESC
");
$stmt->execute([$student_id]);
$announcements = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Announcements | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .announcement-list {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }
        .announcement-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            overflow: hidden;
            border-left: 5px solid var(--warning-color);
        }
        .announcement-header {
            padding: 1rem 1.5rem;
            background: #f8f9fc;
            border-bottom: 1px solid #e3e6f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .announcement-header h3 {
            margin: 0;
            font-size: 1.1rem;
            color: var(--dark-color);
        }
        .announcement-date {
            font-size: 0.8rem;
            color: var(--secondary-color);
        }
        .announcement-body {
            padding: 1.5rem;
            color: var(--dark-color);
            line-height: 1.6;
            white-space: pre-wrap;
        }
        .announcement-footer {
            padding: 0.8rem 1.5rem;
            background: #fdfdfe;
            border-top: 1px solid #f1f3f9;
            font-size: 0.8rem;
            color: var(--secondary-color);
            text-align: right;
        }
        .broadcast-badge {
            background: var(--warning-color);
            color: white;
            padding: 0.2rem 0.6rem;
            border-radius: 20px;
            font-size: 0.7rem;
            font-weight: 700;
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
                    <li><a href="progress.php"><i class="fas fa-chart-line"></i> Progress</a></li>
                    <li class="active"><a href="announcements.php"><i class="fas fa-bullhorn"></i> Announcements</a></li>
                    <li><a href="messages.php"><i class="fas fa-envelope"></i> Messages</a></li>
                    <li><a href="profile.php"><i class="fas fa-user"></i> Profile</a></li>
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
                    <h2 style="color: var(--primary-color);">Announcements</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Important updates and news</p>
                </div>
            </header>

            <div class="announcement-list">
                <?php if (empty($announcements)): ?>
                    <div class="info-card" style="padding: 3rem; text-align: center;">
                        <i class="fas fa-bullhorn" style="font-size: 3rem; color: #dddfeb; margin-bottom: 1rem;"></i>
                        <p>No announcements at this time.</p>
                    </div>
                <?php else: ?>
                    <?php foreach ($announcements as $ann): ?>
                        <div class="announcement-card">
                            <div class="announcement-header">
                                <h3><?php echo $ann['subject']; ?></h3>
                                <div style="display: flex; align-items: center; gap: 1rem;">
                                    <?php if (!$ann['recipient_id']): ?>
                                        <span class="broadcast-badge">GENERAL</span>
                                    <?php endif; ?>
                                    <span class="announcement-date"><?php echo date('M d, Y', strtotime($ann['created_at'])); ?></span>
                                </div>
                            </div>
                            <div class="announcement-body">
                                <?php echo $ann['message_body']; ?>
                            </div>
                            <div class="announcement-footer">
                                Posted by: <?php echo $ann['created_by'] ?: 'Administration'; ?>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>
        </main>
    </div>
</body>
</html>
