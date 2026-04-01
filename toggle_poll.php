<?php
require "db.php";

// 1. πάρε το τελευταίο poll id
$stmt = $conn->query("SELECT MAX(id) AS id FROM polls");
$row = $stmt->fetch(PDO::FETCH_ASSOC);
$id = $row['id'];

// 2. toggle μόνο αυτό
$stmt = $conn->prepare("UPDATE polls SET is_open = NOT is_open WHERE id = ?");
$stmt->execute([$id]);

header("Location: admin.php");