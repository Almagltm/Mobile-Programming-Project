<?php
include 'db_connect.php';

$id = $_POST['id'];
$name = $_POST['name'];
$email = $_POST['email'];

if (!$id || !$name || !$email) {
    echo json_encode(["status" => "error", "message" => "Missing fields"]);
    exit();
}

$sql = "UPDATE users SET name = '$name', email = '$email' WHERE id = $id";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "message" => "Profile updated"]);
} else {
    echo json_encode(["status" => "error", "message" => "Error: " . $conn->error]);
}

$conn->close();
?>
