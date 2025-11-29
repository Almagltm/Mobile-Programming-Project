<?php
include 'db_connect.php';

// Perbaiki data yang sudah salah berdasarkan ID
$fixes = [
    [
        'id' => 3,
        'email' => 'usu@gmail.com',
        'password' => password_hash('333', PASSWORD_DEFAULT),
        'name' => 'usu'
    ],
    [
        'id' => 8,
        'email' => 'selo@gmail.com',
        'password' => password_hash('selo123', PASSWORD_DEFAULT),
        'name' => 'selo'
    ]
];

$success_count = 0;
$error_messages = [];

foreach ($fixes as $fix) {
    $sql = "UPDATE users SET email = '{$fix['email']}', password = '{$fix['password']}', name = '{$fix['name']}' WHERE id = {$fix['id']}";
    
    if ($conn->query($sql) === TRUE) {
        $success_count++;
    } else {
        $error_messages[] = "Error pada ID {$fix['id']}: " . $conn->error;
    }
}

if (count($error_messages) > 0) {
    echo json_encode(["status" => "partial", "success" => $success_count, "errors" => $error_messages]);
} else {
    echo json_encode(["status" => "success", "message" => "Semua data berhasil diperbaiki! ($success_count records)"]);
}

$conn->close();
?>
