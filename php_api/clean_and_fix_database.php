<?php
include 'db_connect.php';

// Hapus semua user yang salah
$delete_sql = "DELETE FROM users WHERE id NOT IN (1)";
$conn->query($delete_sql);

// Tambahkan data yang benar dari registrasi lama (data di-perbaiki)
$data_to_fix = [
    ['email' => 'usu@gmail.com', 'password' => '333', 'name' => 'usu'],
    ['email' => 'gabe@gmail.com', 'password' => '123', 'name' => 'gabe'],
    ['email' => 'tes@gmail.com', 'password' => '12345', 'name' => 'Adelia'],
    ['email' => 'tes@gmail.com', 'password' => '5555', 'name' => 'VaidonS'],
    ['email' => 'selo@gmail.com', 'password' => 'selo', 'name' => 'selo'],
    ['email' => 'vaidon@gmail.com', 'password' => '123', 'name' => 'Vaidon'],
    ['email' => 'vaivai@gmail.com', 'password' => '54321', 'name' => 'vaii'],
];

$success = 0;
$failed = 0;

foreach ($data_to_fix as $user) {
    $hashed_password = password_hash($user['password'], PASSWORD_DEFAULT);
    $email = $conn->real_escape_string($user['email']);
    $name = $conn->real_escape_string($user['name']);
    
    $sql = "INSERT INTO users (email, password, name) VALUES ('$email', '$hashed_password', '$name')";
    
    if ($conn->query($sql) === TRUE) {
        $success++;
    } else {
        $failed++;
    }
}

echo json_encode([
    "status" => "success", 
    "message" => "Database dibersihkan dan diperbaiki",
    "users_restored" => $success,
    "failed" => $failed
]);

$conn->close();
?>
