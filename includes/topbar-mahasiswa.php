<?php
// Variabel opsional: $searchPlaceholder
$searchPlaceholder = $searchPlaceholder ?? 'Cari dalam portal mahasiswa…';
$user = current_user() ?? ['nama_lengkap' => 'Mahasiswa'];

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
<header class="topbar">
    <div class="flex items-center gap-sm flex-1">
        <button class="icon-btn menu-btn" data-sidebar-toggle aria-label="Menu">
            <span class="material-symbols-outlined">menu</span>
        </button>
        <div class="input-icon topbar-search">
            <span class="material-symbols-outlined">search</span>
            <input class="form-control" type="search" placeholder="<?= e($searchPlaceholder) ?>">
        </div>
    </div>
    <div class="topbar-actions">
        <button class="icon-btn" aria-label="Notifikasi">
            <span class="material-symbols-outlined">notifications</span><span class="dot"></span>
        </button>
        <a href="<?= e(url('mahasiswa/profil.php')) ?>" class="avatar"
            style="text-decoration:none"><?= e(user_initials($user['nama_lengkap'])) ?></a>
    </div>
</header>