<?php
// Variabel opsional: $activeMenu ('dashboard' | 'katalog' | 'pengguna' | 'moderasi')
$activeMenu = $activeMenu ?? '';
$user = current_user() ?? ['nama_lengkap' => 'Admin Jurusan', 'role' => 'admin'];

if (!function_exists('user_initials')) {
    function user_initials(string $name): string
    {
        $parts = preg_split('/\s+/', trim($name));
        $first = mb_substr($parts[0] ?? 'A', 0, 1);
        $second = mb_substr($parts[1] ?? '', 0, 1);
        return mb_strtoupper($first . $second);
    }
}

$pendingUlasan = 0;
if (isset($pdo) && $pdo instanceof PDO) {
    $pendingUlasan = (int) $pdo->query("SELECT COUNT(*) FROM ulasan WHERE status_moderasi = 'Pending'")->fetchColumn();
}
?>
<aside class="sidebar">
    <div class="sidebar-brand">
        <a href="<?= e(url('admin/dashboard.php')) ?>" class="brand">
            <span class="brand-mark"><span class="material-symbols-outlined">admin_panel_settings</span></span>
            <span class="brand-text"><strong>SIMAG-JKB</strong><small>Panel Admin Jurusan</small></span>
        </a>
    </div>
    <nav class="sidebar-nav">
        <div class="sidebar-section">Utama</div>
        <a href="<?= e(url('admin/dashboard.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'dashboard' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">dashboard</span>Dashboard
        </a>
        <div class="sidebar-section">Data Master</div>
        <a href="<?= e(url('admin/katalog.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'katalog' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">work</span>Manajemen Katalog
        </a>
        <a href="<?= e(url('admin/pengguna.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'pengguna' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">group</span>Manajemen Pengguna
        </a>
        <div class="sidebar-section">Moderasi</div>
        <a href="<?= e(url('admin/moderasi.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'moderasi' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">gavel</span>Moderasi Ulasan
            <?php if ($pendingUlasan > 0): ?>
                <span class="count"><?= $pendingUlasan ?></span>
            <?php endif; ?>
        </a>
        <div class="sidebar-section">Sistem</div>
        <a href="<?= e(url('actions/auth/logout.php')) ?>" class="sidebar-link">
            <span class="material-symbols-outlined">logout</span>Keluar
        </a>
    </nav>
    <div class="sidebar-footer">
        <div class="sidebar-user">
            <span class="avatar"><?= e(user_initials($user['nama_lengkap'])) ?></span>
            <div class="info">
                <strong><?= e($user['nama_lengkap']) ?></strong>
                <small>Admin Jurusan</small>
            </div>
        </div>
    </div>
</aside>