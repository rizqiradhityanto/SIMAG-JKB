<?php
// Variabel opsional: $activeMenu ('beranda' | 'katalog' | 'disclaimer')
$activeMenu = $activeMenu ?? '';
$user = current_user();
?>
<header class="navbar">
    <div class="container">
        <a href="<?= e(url('index.php')) ?>" class="brand">
            <span class="brand-mark"><span class="material-symbols-outlined">school</span></span>
            <span class="brand-text"><strong>SIMAG-JKB</strong><small>Jurusan Komputer &amp; Bisnis</small></span>
        </a>
        <ul class="nav-links">
            <li><a href="<?= e(url('index.php')) ?>"
                class="<?= $activeMenu === 'beranda' ? 'active' : '' ?>">Beranda</a></li>
            <li><a href="<?= e(url('katalog.php')) ?>" class="<?= $activeMenu === 'katalog' ? 'active' : '' ?>">Katalog
                Lowongan</a></li>
            <li><a href="<?= e(url('index.php#alur')) ?>">Alur Penggunaan</a></li>
            <li><a href="<?= e(url('index.php#faq')) ?>">FAQ</a></li>
            <li><a href="<?= e(url('disclaimer.php')) ?>"
                class="<?= $activeMenu === 'disclaimer' ? 'active' : '' ?>">Disclaimer</a></li>
        </ul>
        <div class="nav-actions">
            <?php if ($user): ?>
                <?php $dashUrl = $user['role'] === 'admin' ? 'admin/dashboard.php' : 'mahasiswa/katalog.php'; ?>
                <a href="<?= e(url($dashUrl)) ?>" class="btn btn-primary hide-mobile">Dashboard</a>
            <?php else: ?>
                <a href="<?= e(url('login.php')) ?>" class="btn btn-ghost hide-mobile">Masuk</a>
                <a href="<?= e(url('register.php')) ?>" class="btn btn-primary hide-mobile">Daftar Akun</a>
            <?php endif; ?>
            <button class="icon-btn nav-toggle" data-nav-toggle aria-label="Buka menu">
                <span class="material-symbols-outlined">menu</span>
            </button>
        </div>
    </div>
</header>