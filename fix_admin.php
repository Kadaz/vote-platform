<?php
require "db.php";

$username = "admin";
$password = "123456";

$hash = password_hash($password, PASSWORD_DEFAULT);

// σβήσε παλιό
$conn->query("DELETE FROM admin_users WHERE username='admin'");

// βάλε σωστό
$stmt = $conn->prepare("INSERT INTO admin_users (username, password_hash) VALUES (?, ?)");
$stmt->execute([$username, $hash]);

echo "OK FIXED ADMIN";