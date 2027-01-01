<?php
// Variabel opsional sebelum include:
// $pageTitle, $pageDescription, $extraCss (array path relatif), $bodyAttr (mis. 'data-page="katalog"')
$pageTitle = $pageTitle ?? 'SIMAG-JKB';
$pageDescription = $pageDescription ?? 'Sistem Informasi Magang — Jurusan Komputer dan Bisnis, Politeknik Negeri Cilacap.';
$extraCss = $extraCss ?? [];
$bodyAttr = $bodyAttr ?? '';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="<?= e($pageDescription) ?>">
    <title><?= e($pageTitle) ?> — SIMAG-JKB</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0..1,0"
        rel="stylesheet">
    <link rel="stylesheet" href="<?= e(url('assets/css/style.css')) ?>">
    <?php foreach ($extraCss as $cssPath): ?>
        <link rel="stylesheet" href="<?= e(url($cssPath)) ?>">
    <?php endforeach; ?>
</head>
<body<?= $bodyAttr !== '' ? ' ' . $bodyAttr : '' ?>>

</body>
</html>