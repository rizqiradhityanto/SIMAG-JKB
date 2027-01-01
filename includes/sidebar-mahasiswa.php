<?php
// Variabel opsional: $activeMenu ('katalog' | 'favorit' | 'pusat-ulasan' | 'ulasan-saya' | 'profil')
$activeMenu = $activeMenu ?? '';
$user = current_user() ?? ['nama_lengkap' => 'Mahasiswa', 'nim' => '-'];

if (!function_exists('user_initials')) {
    function user_initials(string $name): string
    {
        $parts = preg_split('/\s+/', trim($name));
        $first = mb_substr($parts[0] ?? 'M', 0, 1);
        $second = mb_substr($parts[1] ?? '', 0, 1);
        return mb_strtoupper($first . $second);
    }
}
?>
<aside class="sidebar">
    <div class="sidebar-brand">
        <a href="<?= e(url('mahasiswa/katalog.php')) ?>" class="brand">
            <span class="brand-mark"><span class="material-symbols-outlined">school</span></span>
            <span class="brand-text"><strong>SIMAG-JKB</strong><small>Portal Mahasiswa</small></span>
        </a>
    </div>
    <nav class="sidebar-nav">
        <div class="sidebar-section">Lowongan</div>
        <a href="<?= e(url('mahasiswa/katalog.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'katalog' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">travel_explore</span>Katalog Lowongan
        </a>
        <a href="<?= e(url('mahasiswa/favorit.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'favorit' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">bookmarks</span>Favorit Saya
        </a>
        <div class="sidebar-section">Ulasan</div>
        <a href="<?= e(url('mahasiswa/pusat-ulasan.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'pusat-ulasan' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">reviews</span>Pusat Ulasan
        </a>
        <a href="<?= e(url('mahasiswa/ulasan-saya.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'ulasan-saya' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">rate_review</span>Tulis &amp; Riwayat Ulasan
        </a>
        <div class="sidebar-section">Akun</div>
        <a href="<?= e(url('mahasiswa/profil.php')) ?>"
            class="sidebar-link <?= $activeMenu === 'profil' ? 'active' : '' ?>">
            <span class="material-symbols-outlined">account_circle</span>Profil Saya
        </a>
        <a href="<?= e(url('actions/auth/logout.php')) ?>" class="sidebar-link">
            <span class="material-symbols-outlined">logout</span>Keluar
        </a>
    </nav>
    <div class="sidebar-footer">
        <div class="sidebar-user">
            <span class="avatar"><?= e(user_initials($user['nama_lengkap'])) ?></span>
            <div class="info">
                <strong><?= e($user['nama_lengkap']) ?></strong>
                <small><?= e($user['nim'] ?? 'Mahasiswa') ?></small>
            </div>
        </div>
    </div>
</aside>