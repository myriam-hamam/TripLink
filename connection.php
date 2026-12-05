<?php
// Database connection, configured with environment variables (defaults suit a local XAMPP/WAMP setup).
// Example: DB_HOST=localhost DB_USER=root DB_PASS= DB_NAME=booking_app_db

// Show PHP errors only when APP_DEBUG=1 (local development); never show them to users in production.
$debug = getenv("APP_DEBUG") === "1";
error_reporting(E_ALL);
ini_set("display_errors", $debug ? "1" : "0");

$servername = getenv("DB_HOST") ?: "localhost";
$username   = getenv("DB_USER") ?: "root";
$password   = getenv("DB_PASS") !== false ? getenv("DB_PASS") : "";
$dbname     = getenv("DB_NAME") ?: "booking_app_db";

// Turn MySQL errors into exceptions only in debug mode; otherwise check results explicitly.
mysqli_report($debug ? (MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT) : MYSQLI_REPORT_OFF);

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    error_log("Database connection failed: " . $conn->connect_error);
    http_response_code(500);
    die("Service temporarily unavailable. Please try again later.");
}

// utf8mb4 supports Arabic, accented characters and emoji
$conn->set_charset("utf8mb4");
?>
