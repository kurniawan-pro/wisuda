<?php
session_start();
require 'config/koneksi.php'; // pastikan path sesuai struktur folder kamu

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nim = trim($_POST['nim']);
    $password = $_POST['password'];

    // 🔒 Validasi NIM hanya boleh angka
    if (!preg_match('/^[0-9]+$/', $nim)) {
        header('Location: index.php?error=NIM hanya boleh berisi angka tanpa huruf atau simbol!');
        exit;
    }

    // 🔍 Cek data mahasiswa berdasarkan NIM
    $stmt = $conn->prepare("SELECT * FROM mahasiswa WHERE nim = ? LIMIT 1");
    $stmt->bind_param("s", $nim);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 1) {
        $row = $result->fetch_assoc();

        // ✅ Verifikasi password
        if (password_verify($password, $row['password'])) {
            // 🔐 Simpan data ke session
            $_SESSION['nim']  = $row['nim'];
            $_SESSION['nama'] = $row['nama'];

            header('Location: mahasiswa/index.php');
            exit;
        } else {
            header('Location: index.php?error=Password salah!');
            exit;
        }
    } else {
        header('Location: index.php?error=NIM tidak ditemukan!');
        exit;
    }
} else {
    header('Location: index.php');
    exit;
}
