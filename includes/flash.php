<?php
// =====================================================================
// SIMAG-JKB — Flash Message Helper (Pola PRG: Post-Redirect-Get)
// Tipe yang didukung: 'success' | 'danger' | 'warning' | 'info'
// =====================================================================

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

function set_flash(string $type, string $message): void
{
    $_SESSION['flash'] = [
        'type'    => $type,
        'message' => $message,
    ];
}

function render_flash(): void
{
    if (empty($_SESSION['flash'])) {
        return;
    }

    $flash = $_SESSION['flash'];
    unset($_SESSION['flash']);

    $allowed = ['success', 'danger', 'warning', 'info'];
    $type = in_array($flash['type'] ?? '', $allowed, true) ? $flash['type'] : 'info';

    $icons = [
        'success' => 'check_circle',
        'danger'  => 'error',
        'warning' => 'warning',
        'info'    => 'info',
    ];

    $msg = htmlspecialchars((string) ($flash['message'] ?? ''), ENT_QUOTES, 'UTF-8');

    echo '<div class="alert alert-' . $type . ' mb-lg" role="alert">';
    echo '<span class="material-symbols-outlined">' . $icons[$type] . '</span>';
    echo '<div>' . $msg . '</div>';
    echo '</div>';
}