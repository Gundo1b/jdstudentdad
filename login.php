<?php
session_start();
require_once 'db_config.php';

$error = '';
$step = 'email'; // Default step
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (isset($_POST['email']) && !isset($_POST['password']) && !isset($_POST['new_password'])) {
        $email = trim($_POST['email']);
        
        // 1. Check if the email exists in the students table
        $stmt = $pdo->prepare("SELECT id FROM students WHERE email = ?");
        $stmt->execute([$email]);
        $student = $stmt->fetch();

        if ($student) {
            $_SESSION['temp_email'] = $email;
            $_SESSION['student_id'] = $student['id'];

            // 2. Check if they already have a login account
            $stmt = $pdo->prepare("SELECT password_hash FROM login_accounts WHERE email = ?");
            $stmt->execute([$email]);
            $account = $stmt->fetch();

            if ($account) {
                $step = 'password'; // Already has a password
            } else {
                $step = 'create_password'; // Needs to create one
            }
        } else {
            $error = "This email is not registered in our student records.";
        }
    } 
    // Handle Login
    elseif (isset($_POST['password'])) {
        $email = $_SESSION['temp_email'];
        $password = $_POST['password'];

        $stmt = $pdo->prepare("SELECT id, password_hash FROM login_accounts WHERE email = ?");
        $stmt->execute([$email]);
        $account = $stmt->fetch();

        if ($account && password_verify($password, $account['password_hash'])) {
            $_SESSION['logged_in'] = true;
            $_SESSION['user_id'] = $_SESSION['student_id'];
            $_SESSION['email'] = $email;
            header("Location: index.php");
            exit;
        } else {
            $error = "Invalid password.";
            $step = 'password';
        }
    }
    // Handle Password Creation
    elseif (isset($_POST['new_password'])) {
        $email = $_SESSION['temp_email'];
        $new_password = $_POST['new_password'];
        $confirm_password = $_POST['confirm_password'];

        if ($new_password === $confirm_password) {
            $hash = password_hash($new_password, PASSWORD_DEFAULT);
            try {
                $stmt = $pdo->prepare("INSERT INTO login_accounts (email, password_hash) VALUES (?, ?)");
                $stmt->execute([$email, $hash]);
                
                $_SESSION['logged_in'] = true;
                $_SESSION['user_id'] = $_SESSION['student_id'];
                $_SESSION['email'] = $email;
                header("Location: index.php");
                exit;
            } catch (PDOException $e) {
                $error = "Error creating account: " . $e->getMessage();
                $step = 'create_password';
            }
        } else {
            $error = "Passwords do not match.";
            $step = 'create_password';
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | JD Tutoring</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background: linear-gradient(135deg, #4e73df 0%, #224abe 100%);
        }
        .login-card {
            background: white;
            padding: 2.5rem;
            border-radius: 15px;
            box-shadow: 0 1rem 3rem rgba(0,0,0,0.175);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }
        .login-card h2 {
            margin-bottom: 1.5rem;
            color: #4e73df;
        }
        .form-group {
            margin-bottom: 1.2rem;
            text-align: left;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            font-size: 0.9rem;
        }
        .form-group input {
            width: 100%;
            padding: 0.8rem;
            border: 1px solid #d1d3e2;
            border-radius: 5px;
            outline: none;
        }
        .btn-login {
            width: 100%;
            padding: 0.8rem;
            background: #4e73df;
            color: white;
            border: none;
            border-radius: 5px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn-login:hover {
            background: #2e59d9;
        }
        .error-msg {
            color: #e74a3b;
            font-size: 0.85rem;
            margin-bottom: 1rem;
        }
        .back-link {
            display: block;
            margin-top: 1rem;
            font-size: 0.8rem;
            color: #858796;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="login-card">
        <div class="logo">
            <h2 style="border:none; margin:0;">JD Tutoring</h2>
            <p style="color:#858796; margin-bottom: 1.5rem;">Student Portal</p>
        </div>

        <?php if ($error): ?>
            <div class="error-msg"><?php echo $error; ?></div>
        <?php endif; ?>

        <form method="POST">
            <?php if ($step === 'email'): ?>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="Enter your registered email" required autofocus>
                </div>
                <button type="submit" class="btn-login">Next</button>

            <?php elseif ($step === 'password'): ?>
                <div class="form-group">
                    <label>Enter Password</label>
                    <input type="password" name="password" placeholder="Enter your password" required autofocus>
                </div>
                <button type="submit" class="btn-login">Login</button>
                <a href="login.php" class="back-link">Not you? Change email</a>

            <?php elseif ($step === 'create_password'): ?>
                <p style="font-size:0.9rem; color:#1cc88a; margin-bottom:1rem;">Welcome! Please set a password for your account.</p>
                <div class="form-group">
                    <label>New Password</label>
                    <input type="password" name="new_password" placeholder="Min. 6 characters" required autofocus>
                </div>
                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password" name="confirm_password" placeholder="Confirm your password" required>
                </div>
                <button type="submit" class="btn-login">Create & Login</button>
                <a href="login.php" class="back-link">Cancel</a>
            <?php endif; ?>
        </form>
    </div>
</body>
</html>
