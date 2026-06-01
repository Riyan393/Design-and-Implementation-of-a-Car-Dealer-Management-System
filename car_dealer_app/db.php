<?php
$mysqli = new mysqli("localhost", "root", "", "CarDealerDB");

if ($mysqli->connect_errno) {
    die("Database connection failed: " . $mysqli->connect_error);
}
?>
