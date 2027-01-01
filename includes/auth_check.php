<?php
// =====================================================================
// SIMAG-JKB — Session Guard, Kontrak $_SESSION & Helper Keamanan
// Kontrak $_SESSION resmi:
//   $_SESSION['user_id']      (int)
//   $_SESSION['role']         ('admin' | 'mahasiswa')
//   $_SESSION['nama_lengkap'] (string)
//   $_SESSION['email']        (string)
//   $_SESSION['nim']          (string|null, khusus mahasiswa)
// =====================================================================

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

/** Escape output HTML untuk mencegah XSS. */
function e(?string $text): string
{
    return htmlspecialchars((string) $text, ENT_QUOTES, 'UTF-8');
}

/** Membuat URL absolut berdasarkan BASE_URL. */
function url(string $path = ''): string
{
    $base = defined('BASE_URL') ? rtrim(BASE_URL, '/') : '';
    return $base . '/' . ltrim($path, '/');
}

/** Redirect aman dan hentikan eksekusi skrip. */
function redirect(string $path): void
{
    header('Location: ' . url($path));
    exit;
}

function is_logged_in(): bool
{
    return !empty($_SESSION['user_id']) && !empty($_SESSION['role']);
}

function current_user(): ?array
{
    if (!is_logged_in()) {
        return null;
    }
    return [
        'id'           => (int) $_SESSION['user_id'],
        'role'         => $_SESSION['role'],
        'nama_lengkap' => $_SESSION['nama_lengkap'] ?? '',
        'email'        => $_SESSION['email'] ?? '',
        'nim'          => $_SESSION['nim'] ?? null,
    ];
}

function require_login(): void
{
    if (!is_logged_in()) {
        $_SESSION['flash'] = ['type' => 'warning', 'message' => 'Silakan masuk terlebih dahulu untuk mengakses halaman ini.'];
        redirect('login.php');
    }
}

function require_role(string $role): void
{
    require_login();
    if (($_SESSION['role'] ?? '') !== $role) {
        $_SESSION['flash'] = ['type' => 'danger', 'message' => 'Anda tidak memiliki izin untuk mengakses halaman tersebut.'];
        $target = ($_SESSION['role'] === 'admin') ? 'admin/dashboard.php' : 'mahasiswa/katalog.php';
        redirect($target);
    }
}

/** Mencatat log aktivitas admin ke tabel log_aktivitas via PDO. */
function log_activity(PDO $pdo, ?int $adminId, string $tipe, string $ikon, string $deskripsi): void
{
    $stmt = $pdo->prepare(
        'INSERT INTO log_aktivitas (admin_id, tipe, ikon, deskripsi) VALUES (?, ?, ?, ?)'
    );
    $stmt->execute([$adminId, $tipe, $ikon, $deskripsi]);
}