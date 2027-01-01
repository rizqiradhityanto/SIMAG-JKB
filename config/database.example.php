<?php
// =====================================================================
// SIMAG-JKB — Template Konfigurasi Database (PDO)
// Salin file ini menjadi config/database.php dan sesuaikan lokal Anda.
// JANGAN pernah meng-commit config/database.php ke Git!
// =====================================================================

// Sesuaikan BASE_URL sesuai alamat lokal Anda:
// - Jika diakses lewat http://localhost:8888/SIMAG-JKB -> '/SIMAG-JKB'
// - Jika Document Root langsung menunjuk folder SIMAG-JKB -> ''
if (!defined('BASE_URL')) {
    define('BASE_URL', '');
}

$dbHost = '127.0.0.1'; // Wajib 127.0.0.1 (bukan localhost) agar lancar di MAMP + DBngin / XAMPP
$dbPort = '3306';      // DBngin / XAMPP biasanya 3306; MAMP MySQL bawaan biasanya 8889
$dbName = 'simag_jkb';
$dbUser = 'root';
$dbPass = '';          // Sesuaikan password MySQL lokal Anda

$dsn = "mysql:host={$dbHost};port={$dbPort};dbname={$dbName};charset=utf8mb4";

$pdoOptions = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $dbUser, $dbPass, $pdoOptions);
} catch (PDOException $e) {
    http_response_code(500);
    exit('Koneksi database gagal. Periksa konfigurasi di config/database.php.');
}