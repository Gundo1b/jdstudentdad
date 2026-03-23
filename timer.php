<?php
session_start();
require_once 'db_config.php';

if (!isset($_SESSION['logged_in'])) {
    header("Location: login.php");
    exit;
}

$student_id = $_SESSION['user_id'];

// Fetch Student Name
$stmt = $pdo->prepare("SELECT first_name FROM students WHERE id = ?");
$stmt->execute([$student_id]);
$student = $stmt->fetch();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Focus Timer | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .timer-container {
            max-width: 600px;
            margin: 2rem auto;
            text-align: center;
            background: white;
            padding: 3rem;
            border-radius: 20px;
            box-shadow: 0 0.5rem 2rem rgba(0,0,0,0.1);
        }
        .timer-display {
            font-size: 6rem;
            font-weight: 800;
            color: var(--primary-color);
            margin: 1.5rem 0;
            font-variant-numeric: tabular-nums;
        }
        .timer-mode {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--secondary-color);
            text-transform: uppercase;
            letter-spacing: 2px;
        }
        .timer-controls {
            display: flex;
            justify-content: center;
            gap: 1rem;
            margin-top: 2rem;
        }
        .timer-btn {
            padding: 1rem 2rem;
            font-size: 1.1rem;
            font-weight: 700;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .btn-start { background: var(--success-color); color: white; }
        .btn-pause { background: var(--warning-color); color: white; display: none; }
        .btn-reset { background: #eaecf4; color: var(--dark-color); }
        
        .timer-btn:hover { transform: translateY(-2px); opacity: 0.9; }
        
        .mode-switch {
            display: flex;
            justify-content: center;
            background: #f8f9fc;
            padding: 0.5rem;
            border-radius: 50px;
            margin-bottom: 2rem;
        }
        .mode-btn {
            padding: 0.6rem 1.5rem;
            border-radius: 50px;
            border: none;
            cursor: pointer;
            font-weight: 700;
            transition: all 0.3s;
            background: transparent;
            color: var(--secondary-color);
        }
        .mode-btn.active {
            background: var(--primary-color);
            color: white;
            box-shadow: 0 2px 10px rgba(78,115,223,0.3);
        }
        
        .timer-tips {
            margin-top: 3rem;
            text-align: left;
            padding: 1.5rem;
            background: #fdfdfe;
            border-left: 4px solid var(--primary-color);
            border-radius: 8px;
        }
        .timer-tips h4 { margin-top: 0; color: var(--dark-color); }
        .timer-tips p { font-size: 0.9rem; color: var(--secondary-color); line-height: 1.6; }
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
                    <li class="active"><a href="timer.php"><i class="fas fa-stopwatch"></i> Focus Timer</a></li>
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
                    <h2 style="color: var(--primary-color);">Focus Mode</h2>
                    <p style="color: var(--secondary-color); font-size: 0.9rem;">Stay productive with the Pomodoro technique</p>
                </div>
                <div class="user-info">
                    <span><?php echo $student['first_name']; ?></span>
                    <div class="profile-pic"><i class="fas fa-user-circle"></i></div>
                </div>
            </header>

            <div class="timer-container">
                <div class="mode-switch">
                    <button class="mode-btn active" id="workMode" onclick="setMode('work')">Study Time</button>
                    <button class="mode-btn" id="breakMode" onclick="setMode('break')">Short Break</button>
                </div>
                
                <div class="timer-mode" id="timerLabel">Concentrate</div>
                <div class="timer-display" id="timeDisplay">25:00</div>
                
                <div class="timer-controls">
                    <button class="timer-btn btn-start" id="startBtn" onclick="startTimer()">
                        <i class="fas fa-play"></i> Start
                    </button>
                    <button class="timer-btn btn-pause" id="pauseBtn" onclick="pauseTimer()">
                        <i class="fas fa-pause"></i> Pause
                    </button>
                    <button class="timer-btn btn-reset" onclick="resetTimer()">
                        <i class="fas fa-undo"></i> Reset
                    </button>
                </div>

                <div class="timer-tips">
                    <h4><i class="fas fa-lightbulb"></i> Study Tip:</h4>
                    <p>The Pomodoro Technique is simple: Study for 25 minutes, then take a 5-minute break. After 4 sessions, take a longer 15-30 minute break. This keeps your brain fresh!</p>
                </div>
            </div>
        </main>
    </div>

    <script>
        let timer;
        let minutes = 25;
        let seconds = 0;
        let isRunning = false;
        let currentMode = 'work';

        const timeDisplay = document.getElementById('timeDisplay');
        const startBtn = document.getElementById('startBtn');
        const pauseBtn = document.getElementById('pauseBtn');
        const timerLabel = document.getElementById('timerLabel');

        function updateDisplay() {
            let m = minutes < 10 ? '0' + minutes : minutes;
            let s = seconds < 10 ? '0' + seconds : seconds;
            timeDisplay.textContent = `${m}:${s}`;
            document.title = `${m}:${s} - Focus Mode`;
        }

        function setMode(mode) {
            currentMode = mode;
            isRunning = false;
            clearInterval(timer);
            
            startBtn.style.display = 'flex';
            pauseBtn.style.display = 'none';

            if (mode === 'work') {
                minutes = 25;
                timerLabel.textContent = 'Concentrate';
                document.getElementById('workMode').classList.add('active');
                document.getElementById('breakMode').classList.remove('active');
            } else {
                minutes = 5;
                timerLabel.textContent = 'Take a Breath';
                document.getElementById('breakMode').classList.add('active');
                document.getElementById('workMode').classList.remove('active');
            }
            seconds = 0;
            updateDisplay();
        }

        function startTimer() {
            if (isRunning) return;
            isRunning = true;
            startBtn.style.display = 'none';
            pauseBtn.style.display = 'flex';

            timer = setInterval(() => {
                if (seconds === 0) {
                    if (minutes === 0) {
                        clearInterval(timer);
                        isRunning = false;
                        alert(currentMode === 'work' ? 'Study session finished! Take a break.' : 'Break finished! Ready to study?');
                        resetTimer();
                        return;
                    }
                    minutes--;
                    seconds = 59;
                } else {
                    seconds--;
                }
                updateDisplay();
            }, 1000);
        }

        function pauseTimer() {
            isRunning = false;
            clearInterval(timer);
            startBtn.style.display = 'flex';
            pauseBtn.style.display = 'none';
        }

        function resetTimer() {
            setMode(currentMode);
        }
    </script>
</body>
</html>
