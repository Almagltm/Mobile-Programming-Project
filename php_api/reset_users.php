<?php
include 'db_connect.php';

// Hapus semua user kecuali ID 1 yang sudah benar
$sql = "DELETE FROM users WHERE id > 1";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "message" => "Database user berhasil di-reset. Hanya user ID 1 yang tersisa."]);
} else {
    echo json_encode(["status" => "error", "message" => "Error: " . $conn->error]);
}

$conn->close();
?>
