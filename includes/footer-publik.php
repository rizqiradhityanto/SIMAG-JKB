<?php
// Variabel opsional: $extraJs (array path relatif)
$extraJs = $extraJs ?? [];
?>
<footer class="footer">
    <div class="container">
        <div class="footer-grid">
            <div>
                <a href="<?= e(url('index.php')) ?>" class="brand">
                    <span class="brand-mark"><span class="material-symbols-outlined">school</span></span>
                    <span class="brand-text"><strong>SIMAG-JKB</strong><small>Jurusan Komputer &amp;
                        Bisnis</small></span>
                </a>
                <p class="mt-md" style="max-width:320px">Sistem Informasi Magang resmi Jurusan Komputer &amp; Bisnis
                    untuk informasi lowongan dan ulasan magang mahasiswa.</p>
            </div>
            <div>
                <h4>Navigasi</h4>
                <ul>
                    <li><a href="<?= e(url('index.php')) ?>">Beranda</a></li>
                    <li><a href="<?= e(url('katalog.php')) ?>">Katalog Lowongan</a></li>
                    <li><a href="<?= e(url('index.php#faq')) ?>">FAQ</a></li>
                    <li><a href="<?= e(url('disclaimer.php')) ?>">Disclaimer &amp; Tim</a></li>
                </ul>
            </div>
            <div>
                <h4>Akun</h4>
                <ul>
                    <li><a href="<?= e(url('login.php')) ?>">Masuk</a></li>
                    <li><a href="<?= e(url('register.php')) ?>">Daftar</a></li>
                </ul>
            </div>
            <div>
                <h4>Kontak Jurusan</h4>
                <ul>
                    <li><span class="material-symbols-outlined">location_on</span>Gedung Jurusan Komputer &amp; Bisnis,
                        PNC</li>
                    <li><span class="material-symbols-outlined">mail</span>simag.jkb@pnc.ac.id</li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <span>© 2027 SIMAG-JKB · Jurusan Komputer &amp; Bisnis, Politeknik Negeri Cilacap.</span>
            <span><a href="<?= e(url('disclaimer.php')) ?>">Disclaimer</a></span>
        </div>
    </div>
</footer>

<script src="<?= e(url('assets/js/main.js')) ?>"></script>
<?php foreach ($extraJs as $jsPath): ?>
    <script src="<?= e(url($jsPath)) ?>"></script>
<?php endforeach; ?>
</body>

</html>