-- =====================================================================
-- SIMAG-JKB — Database Schema & Seed Data (MySQL / MariaDB)
-- Politeknik Negeri Cilacap · Pemrograman Web (Semester 3)
-- Engine: InnoDB · Charset: utf8mb4
-- =====================================================================

CREATE DATABASE IF NOT EXISTS simag_jkb
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE simag_jkb;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS log_aktivitas;
DROP TABLE IF EXISTS favorit;
DROP TABLE IF EXISTS ulasan;
DROP TABLE IF EXISTS penempatan_magang;
DROP TABLE IF EXISTS lowongan;
DROP TABLE IF EXISTS perusahaan;
DROP TABLE IF EXISTS mahasiswa_profiles;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------------
-- 1. USERS (Autentikasi Multi-Role: Admin & Mahasiswa)
-- PIC Utama: Galang (Auth & Pengguna), Adit (Skema & auth_check)
-- ---------------------------------------------------------------------
CREATE TABLE users (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nama_lengkap  VARCHAR(120) NOT NULL,
  email         VARCHAR(120) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role          ENUM('admin', 'mahasiswa') NOT NULL DEFAULT 'mahasiswa',
  status_akun   ENUM('Menunggu', 'Aktif', 'Nonaktif') NOT NULL DEFAULT 'Menunggu',
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 2. MAHASISWA_PROFILES (Biodata & Akademik 1-to-1 dengan users)
-- PIC Utama: Fadhel (Profil), Galang (Register & Manajemen Pengguna)
-- ---------------------------------------------------------------------
CREATE TABLE mahasiswa_profiles (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id           INT UNSIGNED NOT NULL UNIQUE,
  nim               VARCHAR(20) NOT NULL UNIQUE,
  prodi             VARCHAR(100) NOT NULL,
  angkatan          YEAR NOT NULL,
  ipk               DECIMAL(3,2) DEFAULT NULL,
  email_alternatif  VARCHAR(120) DEFAULT NULL,
  no_hp             VARCHAR(20) DEFAULT NULL,
  kota_domisili     VARCHAR(100) DEFAULT NULL,
  bio               TEXT DEFAULT NULL,
  keahlian          TEXT DEFAULT NULL COMMENT 'Dipisahkan koma, misal: PHP, MySQL, Git',
  linkedin_url      VARCHAR(255) DEFAULT NULL,
  portfolio_url     VARCHAR(255) DEFAULT NULL,
  foto_profil       VARCHAR(255) DEFAULT NULL,
  cv_path           VARCHAR(255) DEFAULT NULL,
  updated_at        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_profile_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 3. PERUSAHAAN (Direktori Perusahaan Mitra Magang)
-- PIC Utama: Rizqi (CRUD Perusahaan), Nirvana (Read Katalog/Detail)
-- ---------------------------------------------------------------------
CREATE TABLE perusahaan (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  kode_perusahaan VARCHAR(20) NOT NULL UNIQUE,
  nama            VARCHAR(150) NOT NULL UNIQUE,
  industri        VARCHAR(100) NOT NULL,
  kota            VARCHAR(100) NOT NULL,
  provinsi        VARCHAR(100) DEFAULT NULL,
  alamat          TEXT NOT NULL,
  deskripsi       TEXT NOT NULL,
  kontak_pic      VARCHAR(100) DEFAULT NULL,
  email_kontak    VARCHAR(120) NOT NULL,
  telepon         VARCHAR(30) DEFAULT NULL,
  website         VARCHAR(255) DEFAULT NULL,
  status          ENUM('Aktif', 'Menunggu', 'Nonaktif') NOT NULL DEFAULT 'Aktif',
  created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 4. LOWONGAN (Katalog Lowongan Magang — Penyatuan Rizqi & Nirvana)
-- PIC Utama: Rizqi (CRUD Lowongan), Nirvana (Filter, Search, Detail)
-- ---------------------------------------------------------------------
CREATE TABLE lowongan (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  kode_lowongan   VARCHAR(20) NOT NULL UNIQUE,
  perusahaan_id   INT UNSIGNED NOT NULL,
  judul_posisi    VARCHAR(150) NOT NULL,
  kategori        VARCHAR(100) NOT NULL,
  kota            VARCHAR(100) NOT NULL,
  work_mode       ENUM('Onsite', 'Hybrid', 'Remote') NOT NULL DEFAULT 'Onsite',
  deskripsi       TEXT NOT NULL,
  tanggung_jawab  TEXT DEFAULT NULL COMMENT 'Pisahkan per baris',
  persyaratan     TEXT NOT NULL,
  skills          TEXT NOT NULL COMMENT 'Dipisahkan koma, misal: PHP, PDO, MySQL',
  prodi_target    VARCHAR(255) DEFAULT NULL COMMENT 'Dipisahkan koma',
  kuota           INT UNSIGNED NOT NULL DEFAULT 1,
  terisi          INT UNSIGNED NOT NULL DEFAULT 0,
  min_ipk         DECIMAL(3,2) DEFAULT 3.00,
  periode         VARCHAR(100) DEFAULT NULL,
  durasi          VARCHAR(50) DEFAULT '3 bulan',
  deadline        DATE NOT NULL,
  kontak_info     VARCHAR(255) NOT NULL COMMENT 'Email HR atau tautan pendaftaran',
  cara_daftar     TEXT DEFAULT NULL,
  status          ENUM('Aktif', 'Draft', 'Ditutup') NOT NULL DEFAULT 'Aktif',
  published_at    DATE DEFAULT NULL,
  created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_lowongan_filter (status, kategori, kota, deadline),
  CONSTRAINT fk_lowongan_perusahaan
    FOREIGN KEY (perusahaan_id) REFERENCES perusahaan(id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 5. PENEMPATAN_MAGANG (Penetapan Magang & Kunci Buka Form Ulasan)
-- PIC Utama: Galang (Atur Penempatan), Fadhel (Cek Status & Tanggal)
-- ---------------------------------------------------------------------
CREATE TABLE penempatan_magang (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id           INT UNSIGNED NOT NULL,
  perusahaan_id     INT UNSIGNED NOT NULL,
  posisi            VARCHAR(150) NOT NULL,
  lokasi_kerja      VARCHAR(150) DEFAULT NULL,
  tanggal_mulai     DATE NOT NULL,
  tanggal_selesai   DATE NOT NULL,
  dosen_pembimbing  VARCHAR(150) DEFAULT NULL,
  mentor_lapangan   VARCHAR(150) DEFAULT NULL,
  nomor_sk          VARCHAR(100) DEFAULT NULL,
  status_magang     ENUM('Berjalan', 'Selesai', 'Dibatalkan') NOT NULL DEFAULT 'Berjalan',
  created_at        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_penempatan_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_penempatan_perusahaan
    FOREIGN KEY (perusahaan_id) REFERENCES perusahaan(id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 6. ULASAN (Ulasan Mahasiswa & Moderasi Admin)
-- PIC Utama: Fadhel (Tulis/Edit/Riwayat/Pusat), Adit (Moderasi Admin)
-- ---------------------------------------------------------------------
CREATE TABLE ulasan (
  id                  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id             INT UNSIGNED NOT NULL,
  penempatan_id       INT UNSIGNED NOT NULL UNIQUE,
  perusahaan_id       INT UNSIGNED NOT NULL,
  posisi              VARCHAR(150) NOT NULL,
  rating              TINYINT UNSIGNED NOT NULL CHECK (rating BETWEEN 1 AND 5),
  rating_mentor       TINYINT UNSIGNED NOT NULL CHECK (rating_mentor BETWEEN 1 AND 5),
  rating_kultur       TINYINT UNSIGNED NOT NULL CHECK (rating_kultur BETWEEN 1 AND 5),
  rating_relevansi    TINYINT UNSIGNED NOT NULL CHECK (rating_relevansi BETWEEN 1 AND 5),
  rating_fasilitas    TINYINT UNSIGNED NOT NULL CHECK (rating_fasilitas BETWEEN 1 AND 5),
  judul_ulasan        VARCHAR(200) NOT NULL,
  isi_ulasan          TEXT NOT NULL,
  rekomendasi         TINYINT(1) NOT NULL DEFAULT 1,
  status_moderasi     ENUM('Draft', 'Pending', 'Disetujui', 'Ditolak') NOT NULL DEFAULT 'Pending',
  kategori_penolakan  VARCHAR(100) DEFAULT NULL,
  catatan_admin       TEXT DEFAULT NULL,
  moderated_by        INT UNSIGNED DEFAULT NULL,
  moderated_at        DATETIME DEFAULT NULL,
  created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_ulasan_status (status_moderasi, perusahaan_id),
  CONSTRAINT fk_ulasan_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_ulasan_penempatan
    FOREIGN KEY (penempatan_id) REFERENCES penempatan_magang(id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_ulasan_perusahaan
    FOREIGN KEY (perusahaan_id) REFERENCES perusahaan(id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_ulasan_moderator
    FOREIGN KEY (moderated_by) REFERENCES users(id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 7. FAVORIT (Bookmark Lowongan Mahasiswa)
-- PIC Utama: Nirvana
-- ---------------------------------------------------------------------
CREATE TABLE favorit (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id     INT UNSIGNED NOT NULL,
  lowongan_id INT UNSIGNED NOT NULL,
  catatan     VARCHAR(255) DEFAULT NULL,
  created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_user_lowongan (user_id, lowongan_id),
  CONSTRAINT fk_favorit_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_favorit_lowongan
    FOREIGN KEY (lowongan_id) REFERENCES lowongan(id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 8. LOG_AKTIVITAS (Riwayat Aktivitas untuk Dashboard Admin)
-- PIC Utama: Rizqi (Read Dashboard), Semua PIC Admin (Insert log)
-- ---------------------------------------------------------------------
CREATE TABLE log_aktivitas (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  admin_id    INT UNSIGNED DEFAULT NULL,
  tipe        ENUM('lowongan', 'perusahaan', 'pengguna', 'penempatan', 'moderasi') NOT NULL,
  ikon        VARCHAR(50) NOT NULL DEFAULT 'info',
  deskripsi   VARCHAR(255) NOT NULL,
  created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_log_admin
    FOREIGN KEY (admin_id) REFERENCES users(id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- =====================================================================
-- SEED DATA DEMO (Siap Pakai untuk Pengujian & Presentasi UAS)
-- Password seluruh akun demo: password123
-- =====================================================================

-- 1. USERS (1 Admin Aktif, 2 Mahasiswa Aktif, 1 Mahasiswa Menunggu Verifikasi)
INSERT INTO users (id, nama_lengkap, email, password_hash, role, status_akun) VALUES
(1, 'Siti Rahmawati, M.Kom', 'admin@jkb.pnc.ac.id', '$2y$12$YvCAtq28/GHlKJ/dRyybeuRhObGOelafm78qlXteoor24DZxX25Fa', 'admin', 'Aktif'),
(2, 'Rizky Aditya Pratama', 'rizky.aditya@student.pnc.ac.id', '$2y$12$YvCAtq28/GHlKJ/dRyybeuRhObGOelafm78qlXteoor24DZxX25Fa', 'mahasiswa', 'Aktif'),
(3, 'Nadia Aulia Putri', 'nadia.aulia@student.pnc.ac.id', '$2y$12$YvCAtq28/GHlKJ/dRyybeuRhObGOelafm78qlXteoor24DZxX25Fa', 'mahasiswa', 'Aktif'),
(4, 'Bima Sakti Nugraha', 'bima.sakti@student.pnc.ac.id', '$2y$12$YvCAtq28/GHlKJ/dRyybeuRhObGOelafm78qlXteoor24DZxX25Fa', 'mahasiswa', 'Menunggu');

-- 2. MAHASISWA_PROFILES
INSERT INTO mahasiswa_profiles (user_id, nim, prodi, angkatan, ipk, email_alternatif, no_hp, kota_domisili, bio, keahlian, linkedin_url, portfolio_url) VALUES
(2, '2341720001', 'D4 Teknologi Rekayasa Perangkat Lunak', 2023, 3.82, 'rizky.dev@gmail.com', '081234567890', 'Cilacap', 'Mahasiswa D4 TRPL yang fokus pada Backend PHP, MySQL, dan REST API.', 'PHP, PDO, MySQL, JavaScript, Git', 'https://linkedin.com/in/rizky-aditya-p', 'https://github.com/rizkyadityap'),
(3, '2341720014', 'D4 Sistem Informasi Bifsnis', 2023, 3.65, 'nadia.aulia@gmail.com', '081298765432', 'Purwokerto', 'Tertarik pada analisis data bisnis dan UI/UX design.', 'SQL, Excel, Figma, Python', 'https://linkedin.com/in/nadia-aulia', 'https://github.com/nadiaaulia'),
(4, '2341720029', 'D3 Teknik Informatika', 2024, 3.40, 'bima.sakti@gmail.com', '085612345678', 'Cilacap', 'Sedang mempelajari pengembangan web fullstack.', 'HTML, CSS, PHP, MySQL', NULL, NULL);

-- 3. PERUSAHAAN (4 Aktif + 1 Menunggu)
INSERT INTO perusahaan (id, kode_perusahaan, nama, industri, kota, provinsi, alamat, deskripsi, kontak_pic, email_kontak, telepon, website, status) VALUES
(1, 'PRS-001', 'PT Telkom Indonesia', 'Telekomunikasi & Digital', 'Bandung', 'Jawa Barat', 'Jl. Japati No. 1, Bandung', 'Perusahaan telekomunikasi dan layanan digital enterprise di Indonesia.', 'Hendra Saputra', 'magang.dbs@telkom-demo.example', '022-45218890', 'https://www.telkom.co.id', 'Aktif'),
(2, 'PRS-002', 'Nusantara Digital Solusi', 'Teknologi Informasi', 'Cilacap', 'Jawa Tengah', 'Jl. Gatot Subroto No. 10, Cilacap', 'Perusahaan pengembang perangkat lunak untuk UMKM dan instansi daerah.', 'Rani Kusuma', 'hrd@nusantaradigital.example', '0282-541200', 'https://nusantaradigital.example', 'Aktif'),
(3, 'PRS-003', 'Cilacap Data Insight', 'Analitik Data', 'Cilacap', 'Jawa Tengah', 'Jl. Jend. Sudirman No. 45, Cilacap', 'Konsultan analitik dan visualisasi data bisnis regional.', 'Budi Santoso', 'karir@cilacapdata.example', '0282-539110', 'https://cilacapdata.example', 'Aktif'),
(4, 'PRS-004', 'Kreasi Piksel Studio', 'Desain & Kreatif', 'Yogyakarta', 'DI Yogyakarta', 'Jl. Kaliurang Km 5, Yogyakarta', 'Studio desain antarmuka produk digital dan identitas visual.', 'Dina Wijaya', 'halo@kreasipiksel.example', '0274-882100', 'https://kreasipiksel.example', 'Aktif'),
(5, 'PRS-005', 'Mitra Niaga Online', 'E-Commerce', 'Semarang', 'Jawa Tengah', 'Jl. Pemuda No. 21, Semarang', 'Platform pemasaran dan operasional e-commerce untuk UMKM.', 'Arif Rahman', 'recruitment@mitraniaga.example', '024-351900', 'https://mitraniaga.example', 'Menunggu');

-- 4. LOWONGAN (4 Aktif termasuk 1 deadline < 7 hari = Segera Ditutup, 1 Draft, 1 Ditutup)
INSERT INTO lowongan (id, kode_lowongan, perusahaan_id, judul_posisi, kategori, kota, work_mode, deskripsi, tanggung_jawab, persyaratan, skills, prodi_target, kuota, terisi, min_ipk, periode, durasi, deadline, kontak_info, cara_daftar, status, published_at) VALUES
(1, 'LWG-001', 1, 'Backend Developer Intern', 'Software Development', 'Bandung', 'Hybrid', 'Terlibat langsung membangun layanan backend aplikasi internal berbasis PHP dan MySQL.', 'Mengembangkan API dan modul backend\nMerancang query MySQL efisien\nBerpartisipasi dalam code review', 'Mahasiswa aktif minimal semester 3, IPK min 3.00, memahami PHP & MySQL.', 'PHP, PDO, MySQL, REST API, Git', 'D4 Teknologi Rekayasa Perangkat Lunak, D4 Sistem Informasi Bisnis', 4, 2, 3.00, '1 Feb - 30 Apr 2027', '3 bulan', '2027-02-15', 'magang.dbs@telkom-demo.example', 'Kirim CV & transkrip via email HR dengan subjek Magang Backend - Nama - NIM.', 'Aktif', '2026-12-20'),
(2, 'LWG-002', 2, 'Frontend Web Developer Intern', 'Software Development', 'Cilacap', 'Onsite', 'Membangun antarmuka sistem informasi UMKM yang responsif dan ramah pengguna.', 'Mengimplementasikan UI responsif\nIntegrasi form dengan backend\nUji lintas browser', 'Mahasiswa aktif JKB, menguasai HTML5, CSS3, dan JavaScript dasar.', 'HTML5, CSS3, JavaScript, Git', 'D4 Teknologi Rekayasa Perangkat Lunak, D3 Teknik Informatika', 3, 1, 3.00, '1 Feb - 30 Apr 2027', '3 bulan', '2027-01-06', 'hrd@nusantaradigital.example', 'Kirim CV dan tautan GitHub ke email HRD sebelum batas pendaftaran.', 'Aktif', '2026-12-18'),
(3, 'LWG-003', 3, 'Data Analyst Intern', 'Data & Analitik', 'Cilacap', 'Hybrid', 'Membantu pengolahan data bisnis dan pembuatan dashboard pelaporan klien.', 'Membersihkan dataset klien\nMenulis query SQL agregasi\nMenyusun visualisasi laporan', 'Mahasiswa aktif JKB, teliti, dan memahami dasar SQL & Excel.', 'SQL, Excel, Visualisasi Data', 'D4 Sistem Informasi Bisnis, D4 Teknologi Rekayasa Perangkat Lunak', 2, 0, 3.20, '1 Mar - 31 Mei 2027', '3 bulan', '2027-02-20', 'karir@cilacapdata.example', 'Kirim CV dan contoh portofolio analisis data ke email rekrutmen.', 'Aktif', '2026-12-22'),
(4, 'LWG-004', 4, 'UI/UX Designer Intern', 'UI/UX Design', 'Yogyakarta', 'Remote', 'Merancang wireframe, prototype, dan design system aplikasi web & mobile.', 'Riset kebutuhan pengguna\nMembuat wireframe dan prototype Figma\nKolaborasi dengan developer', 'Memiliki portofolio desain Figma minimal 2 studi kasus.', 'Figma, Wireframing, Prototyping, Usability Testing', 'D4 Teknologi Rekayasa Perangkat Lunak, D4 Sistem Informasi Bisnis', 2, 1, 3.00, '1 Feb - 30 Apr 2027', '3 bulan', '2027-02-10', 'halo@kreasipiksel.example', 'Kirim CV dan link portofolio Figma/Behance ke email studio.', 'Aktif', '2026-12-24'),
(5, 'LWG-005', 5, 'Digital Marketing Intern', 'Bisnis Digital', 'Semarang', 'Hybrid', 'Membantu kampanye digital dan analisis performa toko online mitra.', 'Riset kata kunci SEO\nEvaluasi performa konten\nLaporan mingguan', 'Mahasiswa aktif JKB yang tertarik pada pemasaran digital.', 'SEO, Copywriting, Analitik', 'D4 Sistem Informasi Bisnis', 3, 0, 2.75, '1 Mar - 31 Mei 2027', '3 bulan', '2027-03-01', 'recruitment@mitraniaga.example', 'Pendaftaran akan dibuka setelah verifikasi kemitraan selesai.', 'Draft', '2026-12-28'),
(6, 'LWG-006', 2, 'IT Support & Jaringan Intern', 'Jaringan & Infrastruktur', 'Cilacap', 'Onsite', 'Mendukung pemeliharaan jaringan lokal dan perangkat keras kantor.', 'Pemeliharaan LAN/Wi-Fi\nTroubleshooting perangkat\nDokumentasi aset IT', 'Memahami dasar jaringan komputer dan troubleshooting.', 'Mikrotik, Networking, Troubleshooting', 'D3 Teknik Informatika', 2, 2, 2.75, '1 Okt - 31 Des 2026', '3 bulan', '2026-12-10', 'hrd@nusantaradigital.example', 'Kuota periode ini sudah terpenuhi.', 'Ditutup', '2026-11-15');

-- 5. PENEMPATAN_MAGANG
-- Mahasiswa id=2 (Rizky): tanggal_selesai SUDAH LEWAT -> Form Ulasan TERBUKA otomatis
-- Mahasiswa id=3 (Nadia): tanggal_selesai MASIH BULAN DEPAN -> Form Ulasan TERKUNCI otomatis
INSERT INTO penempatan_magang (id, user_id, perusahaan_id, posisi, lokasi_kerja, tanggal_mulai, tanggal_selesai, dosen_pembimbing, mentor_lapangan, nomor_sk, status_magang) VALUES
(1, 2, 1, 'Backend Developer Intern', 'Bandung (Hybrid)', '2026-09-01', '2026-12-15', 'Adlan Nugroho, S.Kom., M.T.I.', 'Hendra Saputra', 'ST-JKB/MAG/IX/2026-089', 'Selesai'),
(2, 3, 3, 'Data Analyst Intern', 'Cilacap (Hybrid)', '2026-11-15', '2027-02-28', 'Adlan Nugroho, S.Kom., M.T.I.', 'Budi Santoso', 'ST-JKB/MAG/XI/2026-104', 'Berjalan'),
(3, 2, 2, 'Frontend Web Developer Intern', 'Cilacap (Onsite)', '2026-05-01', '2026-08-01', 'Adlan Nugroho, S.Kom., M.T.I.', 'Rani Kusuma', 'ST-JKB/MAG/V/2026-041', 'Selesai');

-- 6. ULASAN (1 Disetujui, 1 Pending untuk demo Moderasi Adit)
-- Penempatan id=3 sengaja BELUM diulas agar Rizky bisa langsung demo "Tulis Ulasan Baru"
INSERT INTO ulasan (id, user_id, penempatan_id, perusahaan_id, posisi, rating, rating_mentor, rating_kultur, rating_relevansi, rating_fasilitas, judul_ulasan, isi_ulasan, rekomendasi, status_moderasi, kategori_penolakan, catatan_admin, moderated_by, moderated_at) VALUES
(1, 2, 1, 1, 'Backend Developer Intern', 5, 5, 5, 5, 4, 'Pengalaman sangat berharga di tim Backend', 'Mentor sangat suportif dan rutin melakukan code review setiap minggu. Sangat relevan dengan praktikum Pemrograman Web & Basis Data.', 1, 'Disetujui', NULL, NULL, 1, '2026-12-20 10:00:00'),
(2, 3, 2, 3, 'Data Analyst Intern', 4, 4, 4, 5, 4, 'Belajar banyak query SQL analitik nyata', 'Lingkungan kerja ramah dan langsung memegang dataset riil perusahaan. Sangat cocok untuk mahasiswa yang ingin mendalami SQL dan visualisasi.', 1, 'Pending', NULL, NULL, NULL, NULL);

-- 7. FAVORIT (Milik Mahasiswa id=2 untuk demo modul Nirvana)
INSERT INTO favorit (user_id, lowongan_id, catatan) VALUES
(2, 1, 'Prioritas utama, stack PHP & MySQL cocok.'),
(2, 2, 'Dekat domisili Cilacap, deadline sebentar lagi.');

-- 8. LOG_AKTIVITAS (Untuk Dashboard Admin Rizqi)
INSERT INTO log_aktivitas (admin_id, tipe, ikon, deskripsi) VALUES
(1, 'lowongan', 'work', 'Lowongan "Backend Developer Intern" dipublikasikan'),
(1, 'perusahaan', 'apartment', 'Perusahaan "Cilacap Data Insight" ditambahkan'),
(1, 'moderasi', 'verified', 'Ulasan mahasiswa untuk PT Telkom Indonesia disetujui');