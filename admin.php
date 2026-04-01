<?php
session_start();
if (!isset($_SESSION['admin'])) {
    header("Location: login.php");
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Admin Panel</title>

  <!-- 🔥 FAVICON -->
  <link rel="icon" href="favicon.ico" type="image/x-icon">
</head>

<body>

<h2>Admin Panel</h2>

<form action="create_poll.php" method="POST">
  <input name="question" placeholder="Question"><br>
  <input name="options" placeholder="Yes,No,Maybe"><br>
  <button>Create Poll</button>
</form>

<br>

<a href="toggle_poll.php">Toggle Open/Close Poll</a>
<br><br>

<a href="logout.php">Logout</a>

</body>
</html>