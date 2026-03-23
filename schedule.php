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

// Fetch Full Timetable for enrolled subjects
$stmt = $pdo->prepare("
    SELECT t.day_of_week, t.start_time, t.end_time, s.subject_name, tut.first_name as tutor_name, tut.last_name as tutor_surname
    FROM timetable t
    JOIN subjects s ON t.subject_id = s.id
    JOIN student_subjects ss ON ss.subject_id = s.id
    JOIN tutors tut ON t.tutor_id = tut.id
    WHERE ss.student_id = ?
    ORDER BY FIELD(t.day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'), t.start_time
");
$stmt->execute([$student_id]);
$all_classes = $stmt->fetchAll();

// Group classes by day
$schedule = [
    'Monday' => [], 'Tuesday' => [], 'Wednesday' => [], 
    'Thursday' => [], 'Friday' => [], 'Saturday' => [], 'Sunday' => []
];

foreach ($all_classes as $class) {
    $schedule[$class['day_of_week']][] = $class;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Schedule | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .schedule-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
        }
        .day-column {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            overflow: hidden;
        }
        .day-header {
            background: var(--primary-color);
            color: white;
            padding: 1rem;
            text-align: center;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .class-list {
            padding: 1rem;
        }
        .class-item {
            border-left: 4px solid var(--info-color);
            background: #f8f9fc;
            padding: 1rem;
            margin-bottom: 1rem;
            border-radius: 0 8px 8px 0;
            transition: transform 0.2s;
        }
        .class-item:hover {
            transform: scale(1.02);
            background: #f1f3f9;
        }
        .class-time {
            font-weight: 800;
            color: var(--primary-color);
            font-size: 0.9rem;
            margin-bottom: 0.3rem;
        }
        .class-subject {
            font-weight: 700;
            font-size: 1.1rem;
            color: var(--dark-color);
        }
        .class-tutor {
            font-size: 0.85rem;
            color: var(--secondary-color);
            margin-top: 0.5rem;
        }
        .no-classes {
            text-align: center;
            color: var(--secondary-color);
            font-size: 0.9rem;
            padding: 2rem 0;
            font-style: italic;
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
                    <li class="active"><a href="schedule.php"><i class="fas fa-calendar-alt"></i> My Schedule</a></li>
                    <li><a href="homework.php"><i class="fas fa-book"></i> Homework</a></li>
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
                    <h2 style="color: var(--primary-color);">My Weekly Schedule</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Classes for <?php echo $student['first_name'] . ' ' . $student['last_name']; ?></p>
                </div>
                <div class="user-info">
                    <span><?php echo $student['first_name']; ?></span>
                    <div class="profile-pic"><i class="fas fa-user-circle"></i></div>
                </div>
            </header>

            <div class="schedule-grid">
                <?php foreach ($schedule as $day => $classes): ?>
                    <div class="day-column">
                        <div class="day-header"><?php echo $day; ?></div>
                        <div class="class-list">
                            <?php if (empty($classes)): ?>
                                <div class="no-classes">No classes scheduled</div>
                            <?php else: ?>
                                <?php foreach ($classes as $class): ?>
                                    <div class="class-item">
                                        <div class="class-time">
                                            <i class="far fa-clock"></i> 
                                            <?php echo date('H:i', strtotime($class['start_time'])); ?> - 
                                            <?php echo date('H:i', strtotime($class['end_time'])); ?>
                                        </div>
                                        <div class="class-subject"><?php echo $class['subject_name']; ?></div>
                                        <div class="class-tutor">
                                            <i class="fas fa-chalkboard-teacher"></i> 
                                            Tutor: <?php echo $class['tutor_name'] . ' ' . $class['tutor_surname']; ?>
                                        </div>
                                    </div>
                                <?php endforeach; ?>
                            <?php endif; ?>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        </main>
    </div>
</body>
</html>
