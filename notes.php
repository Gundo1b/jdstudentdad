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

// Fetch Notes for this student (where student_id is set)
$stmt = $pdo->prepare("
    SELECT n.*, t.first_name as tutor_name, t.last_name as tutor_surname
    FROM tutor_notes n
    JOIN tutors t ON n.tutor_id = t.id
    WHERE n.student_id = ?
    ORDER BY n.note_date DESC, n.created_at DESC
");
$stmt->execute([$student_id]);
$all_notes = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lesson Notes | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .notes-list {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }
        .note-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            overflow: hidden;
            border-left: 4px solid var(--info-color);
        }
        .note-header {
            padding: 1.25rem 1.5rem;
            background: #f8f9fc;
            border-bottom: 1px solid #e3e6f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .note-header h3 {
            font-size: 1.1rem;
            color: var(--dark-color);
            margin: 0;
        }
        .note-date {
            font-size: 0.85rem;
            color: var(--secondary-color);
            font-weight: 700;
        }
        .note-body {
            padding: 1.5rem;
            font-size: 1rem;
            line-height: 1.6;
            color: var(--dark-color);
            white-space: pre-wrap;
        }
        .note-footer {
            padding: 0.75rem 1.5rem;
            background: #fdfdfe;
            border-top: 1px solid #f1f3f9;
            font-size: 0.85rem;
            color: var(--secondary-color);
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
                    <li class="active"><a href="notes.php"><i class="fas fa-sticky-note"></i> Lesson Notes</a></li>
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
                    <h2 style="color: var(--primary-color);">Lesson Notes</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Review summaries and tips from your tutors</p>
                </div>
                <div class="user-info">
                    <span><?php echo $student['first_name']; ?></span>
                    <div class="profile-pic"><i class="fas fa-user-circle"></i></div>
                </div>
            </header>

            <?php if (empty($all_notes)): ?>
                <div class="table-card" style="padding: 4rem; text-align: center;">
                    <i class="fas fa-sticky-note" style="font-size: 4rem; color: #dddfeb; margin-bottom: 1.5rem;"></i>
                    <h3 style="color: var(--secondary-color);">No lesson notes yet</h3>
                    <p style="color: var(--secondary-color);">Your tutors will share lesson summaries and notes here.</p>
                </div>
            <?php else: ?>
                <div class="notes-list">
                    <?php foreach ($all_notes as $note): ?>
                        <div class="note-card">
                            <div class="note-header">
                                <h3><?php echo htmlspecialchars($note['title']); ?></h3>
                                <span class="note-date"><i class="far fa-calendar-alt"></i> <?php echo date('M d, Y', strtotime($note['note_date'])); ?></span>
                            </div>
                            <div class="note-body"><?php echo nl2br(htmlspecialchars($note['note_body'])); ?></div>
                            <div class="note-footer">
                                <i class="fas fa-user-edit"></i> Shared by Tutor <?php echo htmlspecialchars($note['tutor_name'] . ' ' . $note['tutor_surname']); ?>
                            </div>
                        </div>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        </main>
    </div>
</body>
</html>
