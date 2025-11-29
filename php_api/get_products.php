<?php
include 'db_connect.php';

$sql = "SELECT * FROM products";
$result = $conn->query($sql);

$products = [];
if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        // Convert numeric strings to integers for Flutter compatibility
        $row['id'] = (int)$row['id'];
        $row['stockIn'] = (int)$row['stockIn'];
        $row['stockOut'] = (int)$row['stockOut'];
        $row['stockRemaining'] = (int)$row['stockRemaining'];
        $products[] = $row;
    }
}

echo json_encode($products);

$conn->close();
?>
