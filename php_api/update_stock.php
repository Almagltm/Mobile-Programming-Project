<?php
include 'db_connect.php';

$id = $_POST['id'];
$stockIn = $_POST['stockIn'];
$stockRemaining = $_POST['stockRemaining'];

if (!$id) {
    echo json_encode(["status" => "error", "message" => "Missing ID"]);
    exit();
}

$sql = "UPDATE products SET stockIn = $stockIn, stockRemaining = $stockRemaining WHERE id = $id";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "message" => "Stock updated"]);
} else {
    echo json_encode(["status" => "error", "message" => "Error: " . $conn->error]);
}

$conn->close();
?>
