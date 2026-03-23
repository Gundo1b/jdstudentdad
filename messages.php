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

// Handle Sending a Message (Reply)
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['send_message'])) {
    $tutor_id = $_POST['tutor_id'];
    $subject = trim($_POST['subject']);
    $body = trim($_POST['body']);

    if (!empty($body)) {
        try {
            $stmt = $pdo->prepare("
                INSERT INTO tutor_messages (tutor_id, recipient_type, student_id, message_subject, message_body, direction, is_read) 
                VALUES (?, 'student', ?, ?, ?, 'inbound', 0)
            ");
            $stmt->execute([$tutor_id, $student_id, $subject, $body]);
            $success_msg = "Message sent successfully!";
        } catch (PDOException $e) {
            $error_msg = "Error sending message: " . $e->getMessage();
        }
    } else {
        $error_msg = "Message body cannot be empty.";
    }
}

// Fetch Student Name
$stmt = $pdo->prepare("SELECT first_name, last_name FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$student = $stmt->fetch();

// Fetch Messages involving this student
$stmt = $pdo->prepare("
    SELECT m.*, t.first_name as tutor_name, t.last_name as tutor_surname 
    FROM tutor_messages m
    JOIN tutors t ON m.tutor_id = t.id
    WHERE m.student_id = ? AND m.recipient_type = 'student'
    ORDER BY m.sent_at DESC
");
$stmt->execute([$student_id]);
$messages = $stmt->fetchAll();

// Fetch Tutors for the student (to allow starting new messages)
$stmt = $pdo->prepare("
    SELECT DISTINCT t.id, t.first_name, t.last_name 
    FROM tutors t
    JOIN tutor_subjects ts ON t.id = ts.tutor_id
    JOIN student_subjects ss ON ts.subject_id = ss.subject_id
    WHERE ss.student_id = ?
");
$stmt->execute([$student_id]);
$my_tutors = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Messages | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .message-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 2rem;
        }
        @media (min-width: 992px) {
            .message-grid {
                grid-template-columns: 1fr 2fr;
            }
        }
        .message-list-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            height: 70vh;
            overflow-y: auto;
        }
        .msg-item {
            padding: 1.25rem;
            border-bottom: 1px solid #f1f3f9;
            cursor: pointer;
            transition: background 0.2s;
        }
        .msg-item:hover {
            background: #f8f9fc;
        }
        .msg-item.unread {
            border-left: 4px solid var(--primary-color);
            background: rgba(78, 115, 223, 0.05);
        }
        .msg-meta {
            display: flex;
            justify-content: space-between;
            font-size: 0.75rem;
            color: var(--secondary-color);
            margin-bottom: 0.5rem;
        }
        .msg-subject {
            font-weight: 700;
            color: var(--dark-color);
            margin-bottom: 0.25rem;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .msg-preview {
            font-size: 0.85rem;
            color: var(--secondary-color);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .composer-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            padding: 2rem;
        }
        .form-group {
            margin-bottom: 1.2rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
        }
        .form-group select, .form-group input, .form-group textarea {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #d1d3e2;
            border-radius: 5px;
            outline: none;
        }
        .direction-badge {
            font-size: 0.7rem;
            padding: 0.1rem 0.4rem;
            border-radius: 4px;
            text-transform: uppercase;
        }
        .badge-outbound { background: #e3e6f0; color: #4e73df; }
        .badge-inbound { background: #d1e7dd; color: #0f5132; }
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
                    <li class="active"><a href="messages.php"><i class="fas fa-envelope"></i> Messages</a></li>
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
                    <h2 style="color: var(--primary-color);">Messages</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Chat with your tutors</p>
                </div>
            </header>

            <?php if ($success_msg): ?>
                <div class="alert alert-success"><?php echo $success_msg; ?></div>
            <?php endif; ?>
            <?php if ($error_msg): ?>
                <div class="alert alert-error"><?php echo $error_msg; ?></div>
            <?php endif; ?>

            <div class="message-grid">
                <!-- Message List -->
                <div class="message-list-card">
                    <div class="info-header" style="background: #f8f9fc; padding: 1rem 1.25rem; border-bottom: 1px solid #e3e6f0; font-weight: 700;">
                        Recent History
                    </div>
                    <?php if (empty($messages)): ?>
                        <div style="padding: 2rem; text-align: center; color: var(--secondary-color);">No message history.</div>
                    <?php else: ?>
                        <?php foreach ($messages as $msg): ?>
                            <div class="msg-item <?php echo (!$msg['is_read'] && $msg['direction'] == 'outbound') ? 'unread' : ''; ?>">
                                <div class="msg-meta">
                                    <span><?php echo $msg['tutor_name']; ?> 
                                        <span class="direction-badge <?php echo $msg['direction'] == 'outbound' ? 'badge-outbound' : 'badge-inbound'; ?>">
                                            <?php echo $msg['direction'] == 'outbound' ? 'From Tutor' : 'Your Reply'; ?>
                                        </span>
                                    </span>
                                    <span><?php echo date('M d, H:i', strtotime($msg['sent_at'])); ?></span>
                                </div>
                                <div class="msg-subject"><?php echo $msg['message_subject']; ?></div>
                                <div class="msg-preview"><?php echo $msg['message_body']; ?></div>
                            </div>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </div>

                <!-- Composer -->
                <div class="composer-card">
                    <div class="info-header" style="margin-bottom: 1.5rem; font-weight: 700; color: var(--primary-color);">
                        <i class="fas fa-paper-plane"></i> Send New Message
                    </div>
                    <form method="POST">
                        <div class="form-group">
                            <label>To Tutor</label>
                            <select name="tutor_id" required>
                                <option value="">Select a tutor...</option>
                                <?php foreach ($my_tutors as $t): ?>
                                    <option value="<?php echo $t['id']; ?>"><?php echo $t['first_name'] . ' ' . $t['last_name']; ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Subject</label>
                            <input type="text" name="subject" placeholder="What is this regarding?" required>
                        </div>
                        <div class="form-group">
                            <label>Message Body</label>
                            <textarea name="body" rows="6" placeholder="Type your message here..." required></textarea>
                        </div>
                        <button type="submit" name="send_message" class="btn-mark" style="width: 100%;">Send Message</button>
                    </form>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
