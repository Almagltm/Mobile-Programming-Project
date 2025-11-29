<?php
include 'db_connect.php';

// Fix data yang salah tersimpan
$fixes = [
    [
        'id' => 3,
        'email' => 'usu@gmail.com',
        'password' => '333',
        'name' => 'usu'
    ]
];

foreach ($fixes as $fix) {
    $sql = "UPDATE users SET email = '{$fix['email']}', password = '{$fix['password']}', name = '{$fix['name']}' WHERE id = {$fix['id']}";
    
    if ($conn->query($sql) === TRUE) {
        echo "User ID {$fix['id']} berhasil diperbaiki!<br>";
    } else {
        echo "Error: " . $conn->error . "<br>";
    }
}

$conn->close();
echo "Selesai!";
?>
