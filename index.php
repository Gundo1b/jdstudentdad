<?php
session_start();
require_once 'db_config.php';

// Check if user is logged in
if (!isset($_SESSION['logged_in'])) {
    header("Location: login.php");
    exit;
}

$page_title = "Dashboard";

$student_id = $_SESSION['user_id'];

// Fetch Student Data (used in header)
$stmt = $pdo->prepare("SELECT first_name FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$header_student = $stmt->fetch();

// Fetch dashboard data
$stmt = $pdo->prepare("SELECT first_name, last_name, email FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$student = $stmt->fetch();

$stmt = $pdo->prepare("SELECT COUNT(*) FROM homework_tracking WHERE student_id = ? AND status IN ('Assigned', 'Submitted')");
$stmt->execute([$student_id]);
$pending_homework = $stmt->fetchColumn();

$stmt = $pdo->prepare("
    SELECT t.day_of_week, t.start_time, s.subject_name, tut.first_name as tutor_name
    FROM timetable t
    JOIN subjects s ON t.subject_id = s.id
    JOIN student_subjects ss ON ss.subject_id = s.id
    JOIN tutors tut ON t.tutor_id = tut.id
    WHERE ss.student_id = ?
    ORDER BY FIELD(t.day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'), t.start_time
    LIMIT 5
");
$stmt->execute([$student_id]);
$upcoming_classes = $stmt->fetchAll();

$stmt = $pdo->prepare("
    SELECT h.title, h.due_date, h.status, s.subject_name
    FROM homework_tracking h
    LEFT JOIN subjects s ON h.subject_id = s.id
    WHERE h.student_id = ?
    ORDER BY h.due_date DESC
    LIMIT 5
");
$stmt->execute([$student_id]);
$recent_homework = $stmt->fetchAll();
?>

<?php include 'includes/header.php'; ?>

<!-- Page content starts here -->

            <!-- Attendance Marking Card -->
            <div class="attendance-card">
                <div class="card-body">
                    <div class="attendance-info">
                        <h3><i class="fas fa-clock"></i> Mark Your Attendance</h3>
                        <p>Enter the code provided by your tutor.</p>
                    </div>
                    <form action="mark_attendance.php" method="POST" class="attendance-form">
                        <input type="text" name="attendance_code" placeholder="Enter Code (e.g. ABC12)" required>
                        <button type="submit" class="btn-mark">Submit Code</button>
                    </form>
                </div>
                <?php if (isset($_SESSION['attendance_msg'])): ?>
                    <div class="alert alert-<?php echo $_SESSION['attendance_msg']['type']; ?>">
                        <?php 
                        echo $_SESSION['attendance_msg']['text']; 
                        unset($_SESSION['attendance_msg']); // Clear after showing
                        ?>
                    </div>
                <?php endif; ?>
            </div>

            <section class="stats-grid">
                <div class="stat-card">
                    <div class="icon-box blue"><i class="fas fa-tasks"></i></div>
                    <div class="stat-info">
                        <h3>Pending Homework</h3>
                        <p><?php echo $pending_homework; ?></p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="icon-box green"><i class="fas fa-calendar-check"></i></div>
                    <div class="stat-info">
                        <h3>Upcoming Classes</h3>
                        <p><?php echo count($upcoming_classes); ?></p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="icon-box orange"><i class="fas fa-star"></i></div>
                    <div class="stat-info">
                        <h3>Attendance Rate</h3>
                        <p>95%</p> <!-- Placeholder -->
                    </div>
                </div>
            </section>

            <div class="content-grid">
                <!-- Upcoming Timetable -->
                <div class="table-card">
                    <div class="card-header">
                        <h3>Upcoming Timetable</h3>
                        <a href="#" class="view-all">View All</a>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Subject</th>
                                <th>Day</th>
                                <th>Time</th>
                                <th>Tutor</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if (empty($upcoming_classes)): ?>
                                <tr><td colspan="4">No upcoming classes scheduled.</td></tr>
                            <?php else: ?>
                                <?php foreach ($upcoming_classes as $class): ?>
                                    <tr>
                                        <td><?php echo $class['subject_name']; ?></td>
                                        <td><?php echo $class['day_of_week']; ?></td>
                                        <td><?php echo date('H:i', strtotime($class['start_time'])); ?></td>
                                        <td><?php echo $class['tutor_name']; ?></td>
                                    </tr>
                                <?php endforeach; ?>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>

                <!-- Recent Homework -->
                <div class="table-card">
                    <div class="card-header">
                        <h3>Recent Homework</h3>
                        <a href="#" class="view-all">View All</a>
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Subject</th>
                                <th>Due Date</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if (empty($recent_homework)): ?>
                                <tr><td colspan="4">No homework assigned yet.</td></tr>
                            <?php else: ?>
                                <?php foreach ($recent_homework as $hw): ?>
                                    <tr>
                                        <td><?php echo $hw['title']; ?></td>
                                        <td><?php echo $hw['subject_name'] ?? 'N/A'; ?></td>
                                        <td><?php echo date('M d, Y', strtotime($hw['due_date'])); ?></td>
                                        <td><span class="status-badge <?php echo strtolower($hw['status']); ?>"><?php echo $hw['status']; ?></span></td>
                                    </tr>
                                <?php endforeach; ?>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
<?php include 'includes/footer.php'; ?>
