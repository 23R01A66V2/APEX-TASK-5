<?php
$mysqli = new mysqli("localhost", "root", "", "schooldekho");
$result = $mysqli->query("SELECT * FROM schools");
$rows = [];
while($row = $result->fetch_assoc()) { $rows[] = $row; }
echo json_encode($rows);
?>
