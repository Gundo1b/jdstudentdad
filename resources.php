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

// Fetch Resources (Directly assigned OR shared via tutor_document_shares)
$stmt = $pdo->prepare("
    SELECT DISTINCT d.*, t.first_name as tutor_name, t.last_name as tutor_surname
    FROM tutor_uploaded_documents d
    JOIN tutors t ON d.tutor_id = t.id
    LEFT JOIN tutor_document_shares ds ON d.id = ds.document_id
    WHERE d.student_id = ? 
       OR (ds.recipient_type = 'student' AND ds.student_id = ?)
    ORDER BY d.uploaded_at DESC
");
$stmt->execute([$student_id, $student_id]);
$all_resources = $stmt->fetchAll();

function formatSize($bytes) {
    if ($bytes >= 1048576) {
        return number_format($bytes / 1048576, 2) . ' MB';
    } elseif ($bytes >= 1024) {
        return number_format($bytes / 1024, 2) . ' KB';
    } elseif ($bytes > 1) {
        return $bytes . ' bytes';
    } elseif ($bytes == 1) {
        return $bytes . ' byte';
    } else {
        return '0 bytes';
    }
}

function getFileIcon($filename) {
    $ext = strtolower(pathinfo($filename, PATHINFO_EXTENSION));
    switch ($ext) {
        case 'pdf': return 'fa-file-pdf';
        case 'doc':
        case 'docx': return 'fa-file-word';
        case 'xls':
        case 'xlsx': return 'fa-file-excel';
        case 'ppt':
        case 'pptx': return 'fa-file-powerpoint';
        case 'jpg':
        case 'jpeg':
        case 'png':
        case 'gif': return 'fa-file-image';
        case 'zip':
        case 'rar': return 'fa-file-archive';
        case 'txt': return 'fa-file-alt';
        default: return 'fa-file';
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Study Resources | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .resources-list {
            background: white;
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            overflow: hidden;
        }
        .resource-item {
            padding: 1.25rem 1.5rem;
            border-bottom: 1px solid #f1f3f9;
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: background 0.2s;
        }
        .resource-item:last-child {
            border-bottom: none;
        }
        .resource-item:hover {
            background: #f8f9fc;
        }
        .resource-info {
            display: flex;
            align-items: center;
            gap: 1.25rem;
            flex: 1;
        }
        .file-icon {
            font-size: 2rem;
            width: 40px;
            text-align: center;
        }
        .fa-file-pdf { color: #e74a3b; }
        .fa-file-word { color: #4e73df; }
        .fa-file-excel { color: #1cc88a; }
        .fa-file-powerpoint { color: #f6c23e; }
        .fa-file-image { color: #36b9cc; }
        
        .file-details h4 {
            margin: 0;
            font-size: 1rem;
            color: var(--dark-color);
        }
        .file-meta {
            font-size: 0.85rem;
            color: var(--secondary-color);
            margin-top: 0.2rem;
        }
        .download-btn {
            background: var(--primary-color);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: opacity 0.2s;
        }
        .download-btn:hover {
            opacity: 0.9;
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
                    <li class="active"><a href="resources.php"><i class="fas fa-folder-open"></i> Resources</a></li>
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
                    <h2 style="color: var(--primary-color);">Study Resources</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Worksheets and study guides from your tutors</p>
                </div>
                <div class="user-info">
                    <span><?php echo $student['first_name']; ?></span>
                    <div class="profile-pic"><i class="fas fa-user-circle"></i></div>
                </div>
            </header>

            <?php if (empty($all_resources)): ?>
                <div class="table-card" style="padding: 4rem; text-align: center;">
                    <i class="fas fa-folder-open" style="font-size: 4rem; color: #dddfeb; margin-bottom: 1.5rem;"></i>
                    <h3 style="color: var(--secondary-color);">No resources shared yet</h3>
                    <p style="color: var(--secondary-color);">When your tutors upload files for you, they will appear here.</p>
                </div>
            <?php else: ?>
                <div class="resources-list">
                    <?php foreach ($all_resources as $res): 
                        $file_path = 'tutor/' . $res['file_path'];
                        $icon = getFileIcon($res['original_filename']);
                    ?>
                        <div class="resource-item">
                            <div class="resource-info">
                                <div class="file-icon"><i class="fas <?php echo $icon; ?>"></i></div>
                                <div class="file-details">
                                    <h4><?php echo htmlspecialchars($res['document_title']); ?></h4>
                                    <div class="file-meta">
                                        <span><?php echo $res['original_filename']; ?></span> &bull; 
                                        <span><?php echo formatSize($res['file_size']); ?></span> &bull; 
                                        <span>Shared by <?php echo htmlspecialchars($res['tutor_name']); ?> on <?php echo date('M d, Y', strtotime($res['uploaded_at'])); ?></span>
                                    </div>
                                </div>
                            </div>
                            <a href="<?php echo $file_path; ?>" class="download-btn" download>
                                <i class="fas fa-download"></i> Download
                            </a>
                        </div>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        </main>
    </div>
</body>
</html>
