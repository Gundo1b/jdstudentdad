<?php
// Shared header with sidebar and top-bar for all dashboard pages
// Requires: session started, db_config.php included before this
$student_id = $_SESSION['user_id'];
$stmt = $pdo->prepare("SELECT first_name FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$student = $stmt->fetch();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo isset($page_title) ? $page_title . ' | ' : ''; ?><?php echo $student['first_name'] ?? ''; ?>'s Dashboard</title>
<link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="dashboard-container">
        <!-- Sidebar -->
        <aside class="sidebar" id="sidebar">
            <div class="logo">
                <h2>JD Tutoring</h2>
            </div>
            <nav>
                <ul>
                    <li><a href="index.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'index.php' ? 'active' : ''; ?>"><i class="fas fa-home"></i> Dashboard</a></li>
                    <li><a href="schedule.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'schedule.php' ? 'active' : ''; ?>"><i class="fas fa-calendar-alt"></i> My Schedule</a></li>
                    <li><a href="homework.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'homework.php' ? 'active' : ''; ?>"><i class="fas fa-book"></i> Homework</a></li>
                    <li><a href="planner.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'planner.php' ? 'active' : ''; ?>"><i class="fas fa-tasks"></i> Study Planner</a></li>
                    <li><a href="timer.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'timer.php' ? 'active' : ''; ?>"><i class="fas fa-stopwatch"></i> Focus Timer</a></li>
                    <li><a href="progress.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'progress.php' ? 'active' : ''; ?>"><i class="fas fa-chart-line"></i> Progress</a></li>
                    <li><a href="goals.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'goals.php' ? 'active' : ''; ?>"><i class="fas fa-bullseye"></i> My Goals</a></li>
                    <li><a href="resources.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'resources.php' ? 'active' : ''; ?>"><i class="fas fa-folder-open"></i> Resources</a></li>
                    <li><a href="notes.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'notes.php' ? 'active' : ''; ?>"><i class="fas fa-sticky-note"></i> Lesson Notes</a></li>
                    <li><a href="messages.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'messages.php' ? 'active' : ''; ?>"><i class="fas fa-envelope"></i> Messages</a></li>
                    <li><a href="profile.php" class="<?php echo basename($_SERVER['PHP_SELF']) == 'profile.php' ? 'active' : ''; ?>"><i class="fas fa-user"></i> Profile</a></li>
                </ul>
            </nav>
            <div class="logout">
                <a href="logout.php"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </aside>

        <!-- Main Content -->
        <main class="main-content" id="mainContent">
            <header class="top-bar">
                <div class="top-bar-left">
                    <button class="toggle-sidebar" id="toggleSidebar">
                        <i class="fas fa-bars"></i>
                    </button>
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Search...">
                    </div>
                </div>
                <div class="user-info">
                    <span>Welcome, <?php echo $student['first_name']; ?>!</span>
                    <div class="profile-pic">
                        <i class="fas fa-user-circle"></i>
                    </div>
                </div>
            </header>

            <!-- Page-specific content goes here -->
