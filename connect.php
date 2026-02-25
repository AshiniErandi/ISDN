<?php
// connect db
$host = "localhost";
$user = "root";
$pass = "";          // XAMPP default is empty
$db   = "islandlink_db";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
  die("Database Connection Failed: " . $conn->connect_error);
}
?>