-- Database: wisuda_db
CREATE DATABASE IF NOT EXISTS wisuda_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE wisuda_db;

CREATE TABLE IF NOT EXISTS admin (
  id_admin INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS mahasiswa (
  id_mahasiswa INT AUTO_INCREMENT PRIMARY KEY,
  nim VARCHAR(50) NOT NULL UNIQUE,
  nama VARCHAR(150) NOT NULL,
  password VARCHAR(255) NOT NULL,
  program_studi VARCHAR(150),
  fakultas VARCHAR(150),
  status ENUM('belum daftar','sudah daftar') DEFAULT 'belum daftar'
);

CREATE TABLE IF NOT EXISTS pendaftaran_wisuda (
  id_pendaftaran INT AUTO_INCREMENT PRIMARY KEY,
  nim VARCHAR(50) NOT NULL,
  nama VARCHAR(150) NOT NULL,
  alamat TEXT,
  program_studi VARCHAR(150),
  fakultas VARCHAR(150),
  berkas_ijazah VARCHAR(255),
  berkas_pelunasan_spp VARCHAR(255),
  orang_tua_nama VARCHAR(150),
  orang_tua_telepon VARCHAR(50),
  orang_tua_alamat TEXT,
  tanggal_pendaftaran DATE,
  status_verifikasi ENUM('menunggu','terkonfirmasi','ditolak') DEFAULT 'menunggu'
);

-- Default admin 'kurniawan' password 12345678 (bcrypt)
INSERT INTO admin (username, password) VALUES
('kurniawan', '12345678');

-- Contoh mahasiswa: nim 23146019 password 12345678
INSERT INTO mahasiswa (nim,nama,password,program_studi,fakultas) VALUES
('23146019','Kurniawan Syahputra','12345678','Sistem informasi','Teknik');
