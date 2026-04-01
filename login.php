<?php
session_start();
require "db.php";

if ($_POST) {
    $u = $_POST['username'];
    $p = $_POST['password'];

    $stmt = $conn->prepare("SELECT * FROM admin_users WHERE username=?");
    $stmt->execute([$u]);
    $admin = $stmt->fetch();

    if ($admin && password_verify($p, $admin['password_hash'])) {
        $_SESSION['admin'] = true;
        header("Location: admin.php");
        exit;
    }

    echo "Λάθος login";
}
?>

<form method="POST">
<input name="username" placeholder="username"><br>
<input name="password" type="password"><br>
<button>Login</button>
</form>