<?php
require "db.php";

$poll = $conn->query("SELECT * FROM polls ORDER BY id DESC LIMIT 1")->fetch();

$options = $conn->prepare("
SELECT o.id, o.option_text,
(SELECT COUNT(*) FROM votes v WHERE v.option_id = o.id) as votes
FROM options o WHERE o.poll_id=?
");

$options->execute([$poll['id']]);

echo json_encode([
    "poll" => $poll,
    "options" => $options->fetchAll(PDO::FETCH_ASSOC)
]);