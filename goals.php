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

// Handle Create Goal
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_goal'])) {
    $title = trim($_POST['title']);
    $details = trim($_POST['details']);
    $target_date = $_POST['target_date'] ?: null;
    
    if (!empty($title)) {
        try {
            $stmt = $pdo->prepare("INSERT INTO learning_goals (student_id, title, goal_details, target_date, status, progress_percent) VALUES (?, ?, ?, ?, 'Not Started', 0)");
            $stmt->execute([$student_id, $title, $details, $target_date]);
            $success_msg = "Goal added successfully!";
        } catch (PDOException $e) {
            $error_msg = "Error adding goal: " . $e->getMessage();
        }
    } else {
        $error_msg = "Goal title is required.";
    }
}

// Handle Update Goal Status/Progress
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['update_goal'])) {
    $goal_id = $_POST['goal_id'];
    $status = $_POST['status'];
    $progress = (int)$_POST['progress'];
    
    try {
        // Ensure student only updates their own goals or goals assigned to them
        $stmt = $pdo->prepare("UPDATE learning_goals SET status = ?, progress_percent = ? WHERE id = ? AND student_id = ?");
        $stmt->execute([$status, $progress, $goal_id, $student_id]);
        $success_msg = "Goal updated!";
    } catch (PDOException $e) {
        $error_msg = "Error updating goal: " . $e->getMessage();
    }
}

// Handle Delete Goal (Only student-created ones)
if (isset($_GET['delete_id'])) {
    $delete_id = $_GET['delete_id'];
    try {
        $stmt = $pdo->prepare("DELETE FROM learning_goals WHERE id = ? AND student_id = ? AND tutor_id IS NULL");
        $stmt->execute([$delete_id, $student_id]);
        $success_msg = "Goal deleted!";
    } catch (PDOException $e) {
        $error_msg = "Error deleting goal.";
    }
}

// Fetch Student Name
$stmt = $pdo->prepare("SELECT first_name, last_name FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$student = $stmt->fetch();

// Fetch Learning Goals for this student
$stmt = $pdo->prepare("
    SELECT g.*, t.first_name as tutor_name, t.last_name as tutor_surname
    FROM learning_goals g
    LEFT JOIN tutors t ON g.tutor_id = t.id
    WHERE g.student_id = ?
    ORDER BY g.created_at DESC
");
$stmt->execute([$student_id]);
$all_goals = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Learning Goals | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .goals-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
        }
        .goal-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            padding: 1.5rem;
            display: flex;
            flex-direction: column;
            border-top: 4px solid var(--primary-color);
            position: relative;
        }
        .goal-card.completed { border-top-color: var(--success-color); }
        .goal-card.in-progress { border-top-color: var(--warning-color); }
        
        .goal-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }
        .goal-title {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--dark-color);
            margin: 0;
            padding-right: 2rem;
        }
        .status-badge {
            font-size: 0.75rem;
            padding: 0.25rem 0.6rem;
            border-radius: 20px;
            font-weight: 700;
            text-transform: uppercase;
        }
        .status-not-started { background: #eaecf4; color: #5a5c69; }
        .status-in-progress { background: #f6c23e; color: white; }
        .status-completed { background: #1cc88a; color: white; }
        
        .goal-details {
            font-size: 0.95rem;
            color: var(--secondary-color);
            line-height: 1.5;
            margin-bottom: 1.5rem;
            flex-grow: 1;
        }
        .progress-section { margin-bottom: 1rem; }
        .progress-info {
            display: flex;
            justify-content: space-between;
            font-size: 0.85rem;
            margin-bottom: 0.4rem;
        }
        .progress-bar {
            height: 8px;
            background: #eaecf4;
            border-radius: 4px;
            overflow: hidden;
        }
        .progress-fill {
            height: 100%;
            background: var(--primary-color);
            transition: width 0.3s ease;
        }
        .goal-footer {
            padding-top: 1rem;
            border-top: 1px solid #f1f3f9;
            font-size: 0.85rem;
            color: var(--secondary-color);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        /* Form Styling */
        .add-goal-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            padding: 1.5rem;
            margin-bottom: 2rem;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-bottom: 1rem;
        }
        .form-group { margin-bottom: 1rem; }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            font-size: 0.9rem;
        }
        .form-group input, .form-group textarea, .form-group select {
            width: 100%;
            padding: 0.6rem;
            border: 1px solid #d1d3e2;
            border-radius: 5px;
            outline: none;
        }
        .btn-add {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 0.6rem 1.2rem;
            border-radius: 5px;
            font-weight: 700;
            cursor: pointer;
        }
        .delete-btn {
            color: var(--danger-color);
            font-size: 0.9rem;
            cursor: pointer;
            text-decoration: none;
        }
        .update-form {
            margin-top: 1rem;
            display: flex;
            gap: 0.5rem;
            align-items: center;
        }
        .update-form select, .update-form input {
            padding: 0.3rem;
            font-size: 0.8rem;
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
                    <li class="active"><a href="goals.php"><i class="fas fa-bullseye"></i> My Goals</a></li>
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
                    <h2 style="color: var(--primary-color);">My Learning Goals</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Track your academic objectives</p>
                </div>
                <div class="user-info">
                    <span><?php echo $student['first_name']; ?></span>
                    <div class="profile-pic"><i class="fas fa-user-circle"></i></div>
                </div>
            </header>

            <?php if ($success_msg): ?>
                <div class="alert alert-success" style="background: #d4edda; color: #155724; padding: 1rem; border-radius: 5px; margin-bottom: 1rem;"><?php echo $success_msg; ?></div>
            <?php endif; ?>
            <?php if ($error_msg): ?>
                <div class="alert alert-danger" style="background: #f8d7da; color: #721c24; padding: 1rem; border-radius: 5px; margin-bottom: 1rem;"><?php echo $error_msg; ?></div>
            <?php endif; ?>

            <!-- Add New Goal Form -->
            <div class="add-goal-card">
                <h3 style="margin-bottom: 1rem; color: var(--dark-color);"><i class="fas fa-plus-circle"></i> Create a Personal Goal</h3>
                <form method="POST">
                    <div class="form-group">
                        <label>Goal Title</label>
                        <input type="text" name="title" placeholder="e.g. Master Trigonometry" required>
                    </div>
                    <div class="form-group">
                        <label>Description (Optional)</label>
                        <textarea name="details" rows="2" placeholder="Describe what you want to achieve..."></textarea>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Target Date</label>
                            <input type="date" name="target_date">
                        </div>
                        <div class="form-group" style="display: flex; align-items: flex-end;">
                            <button type="submit" name="add_goal" class="btn-add">Add My Goal</button>
                        </div>
                    </div>
                </form>
            </div>

            <?php if (empty($all_goals)): ?>
                <div class="table-card" style="padding: 4rem; text-align: center;">
                    <i class="fas fa-bullseye" style="font-size: 4rem; color: #dddfeb; margin-bottom: 1.5rem;"></i>
                    <h3 style="color: var(--secondary-color);">No goals set yet</h3>
                    <p style="color: var(--secondary-color);">Set your own goals above or wait for your tutors to assign them.</p>
                </div>
            <?php else: ?>
                <div class="goals-grid">
                    <?php foreach ($all_goals as $goal): 
                        $status_class = 'status-' . strtolower(str_replace(' ', '-', $goal['status']));
                        $card_class = strtolower(str_replace(' ', '-', $goal['status']));
                    ?>
                        <div class="goal-card <?php echo $card_class; ?>">
                            <div class="goal-header">
                                <h3 class="goal-title"><?php echo htmlspecialchars($goal['title']); ?></h3>
                                <span class="status-badge <?php echo $status_class; ?>"><?php echo $goal['status']; ?></span>
                            </div>
                            <div class="goal-details">
                                <?php echo nl2br(htmlspecialchars($goal['goal_details'])); ?>
                                
                                <form method="POST" class="update-form">
                                    <input type="hidden" name="goal_id" value="<?php echo $goal['id']; ?>">
                                    <select name="status">
                                        <option value="Not Started" <?php echo $goal['status'] == 'Not Started' ? 'selected' : ''; ?>>Not Started</option>
                                        <option value="In Progress" <?php echo $goal['status'] == 'In Progress' ? 'selected' : ''; ?>>In Progress</option>
                                        <option value="Completed" <?php echo $goal['status'] == 'Completed' ? 'selected' : ''; ?>>Completed</option>
                                    </select>
                                    <input type="number" name="progress" value="<?php echo $goal['progress_percent']; ?>" min="0" max="100" style="width: 60px;">
                                    <button type="submit" name="update_goal" class="btn-add" style="padding: 0.2rem 0.5rem; font-size: 0.8rem;">Save</button>
                                </form>
                            </div>
                            <div class="progress-section">
                                <div class="progress-info">
                                    <span>Progress</span>
                                    <span><?php echo $goal['progress_percent']; ?>%</span>
                                </div>
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: <?php echo $goal['progress_percent']; ?>%;"></div>
                                </div>
                            </div>
                            <div class="goal-footer">
                                <div class="meta-info">
                                    <i class="fas <?php echo $goal['tutor_id'] ? 'fa-user-tie' : 'fa-user'; ?>"></i> 
                                    <?php if ($goal['tutor_id']): ?>
                                        Tutor: <?php echo htmlspecialchars($goal['tutor_name']); ?>
                                    <?php else: ?>
                                        Personal Goal
                                    <?php endif; ?>
                                </div>
                                <?php if (!$goal['tutor_id']): ?>
                                    <a href="?delete_id=<?php echo $goal['id']; ?>" class="delete-btn" onclick="return confirm('Delete this goal?')"><i class="fas fa-trash"></i></a>
                                <?php endif; ?>
                            </div>
                        </div>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        </main>
    </div>
</body>
</html>
