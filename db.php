<?php
$host = "localhost";
$db = "voting_app";
$user = "root";
$pass = "3227";

$conn = new PDO("mysql:host=$host;dbname=$db", $user, $pass);
$conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
?>