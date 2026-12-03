<!-- As far as I know, this is not the best practice to expose sensitive data here. -->
<!-- To prevent from leaking, I would use .env file and put these data and recall them here. -->
<!-- But as this is an assignment project, I would not implement that. -->
<?php
$host = 'localhost';
$dbname = 'yangon_atelier';
$charset = 'utf8mb4';
$username = 'nexus';
$password = 'thuyumyat';

// Data Source Name
// driver:key1=value1;key2=value2;key3=value3
$dsn = "mysql:host={$host};dbname={$dbname};charset={$charset}";

// PHP Data Object
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false,
];

try {
    $pdo = new PDO($dsn, $username, $password, $options);
} catch (PDOException $e) {
    error_log("Database connection failed: " . $e->getMessage() . "\n", 3, __DIR__ . '/../error.log');
    die("A database connection error occurred. Please try again later.");
}
