<?php
$host = "localhost";        // Usually localhost
$user = "root";             // Your MySQL username
$pass = "";                 // Your MySQL password
$dbname = "xrgconos_dash"; // Your database name


try {
$pdo = new PDO("mysql:host=$host;dbname=$dbname", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    
    // Ensure required tables exist
    require_once 'db_setup.php';
} catch (PDOException $e) {
    die("Connection failed: " . $e->getMessage());
}
?>
