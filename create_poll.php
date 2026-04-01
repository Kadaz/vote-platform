<?php
require "db.php";

$q = $_POST['question'];
$options = explode(",", $_POST['options']);

$conn->beginTransaction();

$stmt = $conn->prepare("INSERT INTO polls (question) VALUES (?)");
$stmt->execute([$q]);
$poll_id = $conn->lastInsertId();

$stmt = $conn->prepare("INSERT INTO options (poll_id, option_text) VALUES (?, ?)");

foreach ($options as $opt) {
    $stmt->execute([$poll_id, trim($opt)]);
}

$conn->commit();

header("Location: admin.php");