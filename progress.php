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

// Fetch Progress Data for this student
$stmt = $pdo->prepare("
    SELECT p.*, s.subject_name 
    FROM progress_tracking p
    JOIN subjects s ON p.subject_id = s.id
    WHERE p.student_id = ?
    ORDER BY p.academic_year DESC, s.subject_name ASC
");
$stmt->execute([$student_id]);
$progress_records = $stmt->fetchAll();

// Function to safely decode and display marks
function formatMarks($json_str) {
    if (!$json_str || $json_str == 'null') return '-';
    $marks = json_decode($json_str, true);
    if (!is_array($marks)) return $json_str;
    
    // Filter out nulls and join with commas
    $filtered = array_filter($marks, function($v) { return !is_null($v); });
    return empty($filtered) ? '-' : implode(', ', $filtered);
}

// Function to calculate average for a month string
function getAverage($json_str) {
    if (!$json_str || $json_str == 'null') return null;
    $marks = json_decode($json_str, true);
    if (!is_array($marks)) return null;
    
    $filtered = array_filter($marks, function($v) { return is_numeric($v); });
    if (empty($filtered)) return null;
    
    return round(array_sum($filtered) / count($filtered), 1);
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Progress | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .progress-container {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }
        .subject-progress-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15);
            overflow: hidden;
        }
        .subject-header {
            background: #f8f9fc;
            padding: 1.25rem 1.5rem;
            border-bottom: 1px solid #e3e6f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .subject-header h3 {
            margin: 0;
            color: var(--primary-color);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .year-badge {
            background: var(--primary-color);
            color: white;
            padding: 0.2rem 0.6rem;
            border-radius: 4px;
            font-size: 0.8rem;
            font-weight: 700;
        }
        .marks-table-wrapper {
            overflow-x: auto;
        }
        .marks-table {
            width: 100%;
            border-collapse: collapse;
        }
        .marks-table th {
            background: #fdfdfe;
            color: var(--secondary-color);
            font-size: 0.75rem;
            text-transform: uppercase;
            padding: 1rem;
            border-bottom: 2px solid #e3e6f0;
        }
        .marks-table td {
            padding: 1rem;
            text-align: center;
            border-bottom: 1px solid #e3e6f0;
            font-size: 0.9rem;
        }
        .avg-col {
            background: #f8f9fc;
            font-weight: 700;
            color: var(--primary-color);
        }
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border-radius: 12px;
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
                    <li class="active"><a href="progress.php"><i class="fas fa-chart-line"></i> Progress</a></li>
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
                    <h2 style="color: var(--primary-color);">Academic Progress</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Performance tracking for <?php echo $student['first_name']; ?></p>
                </div>
            </header>

            <div class="progress-container">
                <?php if (empty($progress_records)): ?>
                    <div class="empty-state">
                        <i class="fas fa-chart-bar" style="font-size: 4rem; margin-bottom: 1rem; opacity: 0.2;"></i>
                        <h3>No progress data found.</h3>
                        <p>Your tutors haven't uploaded any marks for the current academic year yet.</p>
                    </div>
                <?php else: ?>
                    <?php foreach ($progress_records as $record): ?>
                        <div class="subject-progress-card">
                            <div class="subject-header">
                                <h3><i class="fas fa-graduation-cap"></i> <?php echo $record['subject_name']; ?></h3>
                                <span class="year-badge">Year: <?php echo $record['academic_year']; ?></span>
                            </div>
                            <div class="marks-table-wrapper">
                                <table class="marks-table">
                                    <thead>
                                        <tr>
                                            <th>Jan</th><th>Feb</th><th>Mar</th><th>Apr</th><th>May</th><th>Jun</th>
                                            <th>Jul</th><th>Aug</th><th>Sep</th><th>Oct</th><th>Nov</th><th>Dec</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td><?php echo formatMarks($record['january_marks']); ?></td>
                                            <td><?php echo formatMarks($record['february_marks']); ?></td>
                                            <td><?php echo formatMarks($record['march_marks']); ?></td>
                                            <td><?php echo formatMarks($record['april_marks']); ?></td>
                                            <td><?php echo formatMarks($record['may_marks']); ?></td>
                                            <td><?php echo formatMarks($record['june_marks']); ?></td>
                                            <td><?php echo formatMarks($record['july_marks']); ?></td>
                                            <td><?php echo formatMarks($record['august_marks']); ?></td>
                                            <td><?php echo formatMarks($record['september_marks']); ?></td>
                                            <td><?php echo formatMarks($record['october_marks']); ?></td>
                                            <td><?php echo formatMarks($record['november_marks']); ?></td>
                                            <td><?php echo formatMarks($record['december_marks']); ?></td>
                                        </tr>
                                        <tr class="avg-row">
                                            <td colspan="12" style="text-align: right; border-bottom: none; padding: 0.5rem 1.5rem;">
                                                <span style="color: var(--secondary-color); font-weight: 400; font-size: 0.8rem;">OVERALL SUBJECT STATUS: </span>
                                                <span style="color: var(--success-color); font-weight: 700;">TRACKING ACTIVE</span>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>
        </main>
    </div>
</body>
</html>
