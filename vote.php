<?php
require "db.php";

$option_id = $_GET['option'];
$ip = $_SERVER['REMOTE_ADDR'];

// check last poll
$poll = $conn->query("SELECT * FROM polls ORDER BY id DESC LIMIT 1")->fetch();

if (!$poll['is_open']) exit;

// prevent double vote
$stmt = $conn->prepare("SELECT * FROM votes WHERE poll_id=? AND ip_address=?");
$stmt->execute([$poll['id'], $ip]);

if ($stmt->fetch()) exit;

$stmt = $conn->prepare("INSERT INTO votes (poll_id, option_id, ip_address) VALUES (?, ?, ?)");
$stmt->execute([$poll['id'], $option_id, $ip]);