<?php
session_start();
require_once 'db_config.php';

if (!isset($_SESSION['logged_in'])) {
    header("Location: login.php");
    exit;
}

$student_id = $_SESSION['user_id'];
$success_msg = '';
$error_msg = '';

// Handle AJAX Toggles
if (isset($_GET['toggle_id'])) {
    $task_id = $_GET['toggle_id'];
    $stmt = $pdo->prepare("UPDATE student_todo_list SET is_completed = 1 - is_completed WHERE id = ? AND student_id = ?");
    $stmt->execute([$task_id, $student_id]);
    exit;
}

// Handle Task Addition
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_task'])) {
    $task_name = trim($_POST['task_name']);
    if (!empty($task_name)) {
        $stmt = $pdo->prepare("INSERT INTO student_todo_list (student_id, task_name) VALUES (?, ?)");
        $stmt->execute([$student_id, $task_name]);
        header("Location: planner.php");
        exit;
    }
}

// Handle Deletion
if (isset($_GET['delete_id'])) {
    $stmt = $pdo->prepare("DELETE FROM student_todo_list WHERE id = ? AND student_id = ?");
    $stmt->execute([$_GET['delete_id'], $student_id]);
    header("Location: planner.php");
    exit;
}

// Fetch Student Name
$stmt = $pdo->prepare("SELECT first_name FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$student = $stmt->fetch();

// Fetch Tasks
$stmt = $pdo->prepare("SELECT * FROM student_todo_list WHERE student_id = ? ORDER BY created_at DESC");
$stmt->execute([$student_id]);
$tasks = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Study Planner | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .planner-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            max-width: 800px;
            margin: 0 auto;
            overflow: hidden;
        }
        .planner-header {
            padding: 2rem;
            background: var(--primary-color);
            color: white;
        }
        .add-task-form {
            display: flex;
            gap: 1rem;
            margin-top: 1rem;
        }
        .add-task-form input {
            flex: 1;
            padding: 0.8rem 1.2rem;
            border-radius: 8px;
            border: none;
            outline: none;
            font-size: 1rem;
        }
        .btn-add-task {
            background: var(--success-color);
            color: white;
            border: none;
            padding: 0 1.5rem;
            border-radius: 8px;
            font-weight: 700;
            cursor: pointer;
        }
        
        .task-list {
            padding: 1rem 0;
        }
        .task-item {
            display: flex;
            align-items: center;
            padding: 1rem 2rem;
            border-bottom: 1px solid #f1f3f9;
            transition: background 0.2s;
        }
        .task-item:last-child { border-bottom: none; }
        .task-item:hover { background: #f8f9fc; }
        
        .task-checkbox {
            width: 22px;
            height: 22px;
            border-radius: 50%;
            border: 2px solid #d1d3e2;
            cursor: pointer;
            margin-right: 1.2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
        }
        .task-checkbox.checked {
            background: var(--success-color);
            border-color: var(--success-color);
            color: white;
        }
        .task-name {
            flex: 1;
            font-size: 1.05rem;
            color: var(--dark-color);
            transition: all 0.2s;
        }
        .task-item.completed .task-name {
            text-decoration: line-through;
            color: var(--secondary-color);
            opacity: 0.7;
        }
        .delete-task {
            color: #d1d3e2;
            cursor: pointer;
            padding: 0.5rem;
            transition: color 0.2s;
        }
        .delete-task:hover { color: var(--danger-color); }
        
        .empty-state {
            padding: 4rem 2rem;
            text-align: center;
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
                    <li class="active"><a href="planner.php"><i class="fas fa-tasks"></i> Study Planner</a></li>
                    <li><a href="timer.php"><i class="fas fa-stopwatch"></i> Focus Timer</a></li>
                    <li><a href="goals.php"><i class="fas fa-bullseye"></i> My Goals</a></li>
                    <li><a href="resources.php"><i class="fas fa-folder-open"></i> Resources</a></li>
                    <li><a href="notes.php"><i class="fas fa-sticky-note"></i> Lesson Notes</a></li>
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
                    <h2 style="color: var(--primary-color);">Personal Study Planner</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Organize your own revision and daily tasks</p>
                </div>
                <div class="user-info">
                    <span><?php echo $student['first_name']; ?></span>
                    <div class="profile-pic"><i class="fas fa-user-circle"></i></div>
                </div>
            </header>

            <div class="planner-card">
                <div class="planner-header">
                    <h3>Today's Focus List</h3>
                    <form method="POST" class="add-task-form">
                        <input type="text" name="task_name" placeholder="What do you need to study today?" required autocomplete="off">
                        <button type="submit" name="add_task" class="btn-add-task">Add Task</button>
                    </form>
                </div>

                <div class="task-list">
                    <?php if (empty($tasks)): ?>
                        <div class="empty-state">
                            <i class="fas fa-clipboard-list" style="font-size: 3rem; margin-bottom: 1rem; opacity: 0.2;"></i>
                            <p>Your planner is empty. Add a task to get started!</p>
                        </div>
                    <?php else: ?>
                        <?php foreach ($tasks as $task): ?>
                            <div class="task-item <?php echo $task['is_completed'] ? 'completed' : ''; ?>" id="task-<?php echo $task['id']; ?>">
                                <div class="task-checkbox <?php echo $task['is_completed'] ? 'checked' : ''; ?>" onclick="toggleTask(<?php echo $task['id']; ?>)">
                                    <i class="fas fa-check" style="font-size: 0.8rem; <?php echo $task['is_completed'] ? '' : 'display:none;'; ?>"></i>
                                </div>
                                <div class="task-name"><?php echo htmlspecialchars($task['task_name']); ?></div>
                                <a href="planner.php?delete_id=<?php echo $task['id']; ?>" class="delete-task" onclick="return confirm('Remove this task?')">
                                    <i class="fas fa-times"></i>
                                </a>
                            </div>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </div>
            </div>
        </main>
    </div>

    <script>
        function toggleTask(id) {
            const item = document.getElementById('task-' + id);
            const checkbox = item.querySelector('.task-checkbox');
            const checkIcon = checkbox.querySelector('.fa-check');
            
            // Optimistic UI update
            const isCompleted = item.classList.toggle('completed');
            checkbox.classList.toggle('checked');
            checkIcon.style.display = isCompleted ? 'block' : 'none';
            
            // Send to server
            fetch('planner.php?toggle_id=' + id);
        }
    </script>
</body>
</html>
