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

// Fetch all homework for this student
$stmt = $pdo->prepare("
    SELECT h.*, s.subject_name, t.first_name as tutor_name, t.last_name as tutor_surname
    FROM homework_tracking h
    LEFT JOIN subjects s ON h.subject_id = s.id
    LEFT JOIN tutors t ON h.tutor_id = t.id
    WHERE h.student_id = ?
    ORDER BY h.due_date DESC
");
$stmt->execute([$student_id]);
$all_homework = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Homework | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .homework-list {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }
        .homework-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }
        .homework-header {
            padding: 1.25rem 1.5rem;
            background: #f8f9fc;
            border-bottom: 1px solid #e3e6f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .homework-header h3 {
            font-size: 1.1rem;
            color: var(--primary-color);
            margin: 0;
        }
        .homework-body {
            padding: 1.5rem;
            display: grid;
            grid-template-columns: 1fr;
            gap: 1.5rem;
        }
        @media (min-width: 768px) {
            .homework-body {
                grid-template-columns: 2fr 1fr;
            }
        }
        .details-section h4 {
            font-size: 0.9rem;
            color: var(--secondary-color);
            text-transform: uppercase;
            margin-bottom: 0.5rem;
        }
        .details-content {
            font-size: 1rem;
            line-height: 1.6;
            color: var(--dark-color);
            white-space: pre-wrap;
        }
        .meta-section {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            background: #fdfdfe;
            padding: 1rem;
            border-radius: 8px;
            border: 1px solid #e3e6f0;
        }
        .meta-item {
            display: flex;
            justify-content: space-between;
            font-size: 0.9rem;
        }
        .meta-label {
            font-weight: 700;
            color: var(--secondary-color);
        }
        .score-badge {
            display: inline-block;
            padding: 0.4rem 0.8rem;
            background: var(--primary-color);
            color: white;
            border-radius: 20px;
            font-weight: 700;
            font-size: 0.85rem;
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
                    <li class="active"><a href="homework.php"><i class="fas fa-book"></i> Homework</a></li>
                    <li><a href="planner.php"><i class="fas fa-tasks"></i> Study Planner</a></li>
                    <li><a href="timer.php"><i class="fas fa-stopwatch"></i> Focus Timer</a></li>
                    <li><a href="progress.php"><i class="fas fa-chart-line"></i> Progress</a></li>
                    <li><a href="goals.php"><i class="fas fa-bullseye"></i> My Goals</a></li>
                    <li><a href="resources.php"><i class="fas fa-folder-open"></i> Resources</a></li>
                    <li><a href="notes.php"><i class="fas fa-sticky-note"></i> Lesson Notes</a></li>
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
                    <h2 style="color: var(--primary-color);">My Homework</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Assignments and tracking</p>
                </div>
                <div class="user-info">
                    <span><?php echo $student['first_name']; ?></span>
                    <div class="profile-pic"><i class="fas fa-user-circle"></i></div>
                </div>
            </header>

            <div class="homework-list">
                <?php if (empty($all_homework)): ?>
                    <div class="table-card" style="padding: 2rem; text-align: center;">
                        <i class="fas fa-book-open" style="font-size: 3rem; color: #dddfeb; margin-bottom: 1rem;"></i>
                        <p style="color: var(--secondary-color);">No homework assigned yet.</p>
                    </div>
                <?php else: ?>
                    <?php foreach ($all_homework as $hw): ?>
                        <div class="homework-card">
                            <div class="homework-header">
                                <h3><?php echo $hw['title']; ?></h3>
                                <span class="status-badge <?php echo strtolower($hw['status']); ?>"><?php echo $hw['status']; ?></span>
                            </div>
                            <div class="homework-body">
                                <div class="details-section">
                                    <h4>Homework Details</h4>
                                    <div class="details-content"><?php echo $hw['homework_details'] ?: 'No details provided.'; ?></div>
                                    
                                    <?php if ($hw['extra_questions']): ?>
                                        <h4 style="margin-top: 1.5rem;">Extra Questions / Notes</h4>
                                        <div class="details-content"><?php echo $hw['extra_questions']; ?></div>
                                    <?php endif; ?>
                                </div>
                                <div class="meta-section">
                                    <div class="meta-item">
                                        <span class="meta-label">Subject:</span>
                                        <span><?php echo $hw['subject_name'] ?: 'N/A'; ?></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Tutor:</span>
                                        <span><?php echo $hw['tutor_name'] . ' ' . $hw['tutor_surname']; ?></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Assigned:</span>
                                        <span><?php echo date('M d, Y', strtotime($hw['assigned_date'])); ?></span>
                                    </div>
                                    <div class="meta-item" style="color: var(--danger-color); font-weight: 700;">
                                        <span class="meta-label" style="color: var(--danger-color);">Due Date:</span>
                                        <span><?php echo date('M d, Y', strtotime($hw['due_date'])); ?></span>
                                    </div>
                                    <?php if ($hw['score']): ?>
                                        <div class="meta-item" style="margin-top: 0.5rem; border-top: 1px solid #eee; padding-top: 0.5rem;">
                                            <span class="meta-label">Score:</span>
                                            <span class="score-badge"><?php echo $hw['score']; ?></span>
                                        </div>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>
        </main>
    </div>
</body>
</html>
