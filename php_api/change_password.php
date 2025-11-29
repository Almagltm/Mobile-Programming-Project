<?php
include 'db_connect.php';

$email = $_POST['email'];
$old_password = $_POST['old_password'];
$new_password = $_POST['new_password'];

if (!$email || !$old_password || !$new_password) {
    echo json_encode(["status" => "error", "message" => "Missing fields"]);
    exit();
}

// Check if user exists and old password matches
$sql = "SELECT * FROM users WHERE email = '$email'";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    $row = $result->fetch_assoc();
    
    // Verify old password
    if (password_verify($old_password, $row['password'])) {
        // Hash new password
        $hashed_password = password_hash($new_password, PASSWORD_DEFAULT);
        
        // Update password
        $update_sql = "UPDATE users SET password = '$hashed_password' WHERE email = '$email'";
        if ($conn->query($update_sql) === TRUE) {
            echo json_encode(["status" => "success", "message" => "Password changed successfully"]);
        } else {
            echo json_encode(["status" => "error", "message" => "Error: " . $conn->error]);
        }
    } else {
        echo json_encode(["status" => "error", "message" => "Old password is incorrect"]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "User not found"]);
}

$conn->close();
?>
