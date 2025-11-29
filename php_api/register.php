<?php
include 'db_connect.php';

$email = $_POST['email'];
$password = $_POST['password'];
$name = $_POST['name'];

if (!$email || !$password || !$name) {
    echo json_encode(["status" => "error", "message" => "Missing fields"]);
    exit();
}

// Check if email exists
$check = $conn->query("SELECT id FROM users WHERE email = '$email'");
if ($check->num_rows > 0) {
    echo json_encode(["status" => "error", "message" => "Email already exists"]);
} else {
    // Hash password untuk keamanan
    $hashedPassword = password_hash($password, PASSWORD_DEFAULT);
    
    $sql = "INSERT INTO users (email, password, name) VALUES ('$email', '$hashedPassword', '$name')";
    if ($conn->query($sql) === TRUE) {
        echo json_encode(["status" => "success", "message" => "User registered"]);
    } else {
        echo json_encode(["status" => "error", "message" => "Error: " . $conn->error]);
    }
}

$conn->close();
?>
