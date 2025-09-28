<?php
// DB config - change before production
$DB_HOST = 'localhost';
$DB_USER = 'root';
$DB_PASS = '';
$DB_NAME = 'energyclub';

function db() {
    global $DB_HOST, $DB_USER, $DB_PASS, $DB_NAME;
    $conn = new mysqli($DB_HOST, $DB_USER, $DB_PASS, $DB_NAME);
    if ($conn->connect_error) die('DB conn error: '.$conn->connect_error);
    $conn->set_charset('utf8mb4');
    return $conn;
}

session_start();
?>