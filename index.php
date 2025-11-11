<?php
session_start();
if (isset($_SESSION['nim'])) header('Location: mahasiswa/index.php');
if (isset($_SESSION['admin'])) header('Location: admin/index.php');
?>
<!doctype html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Login Mahasiswa</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
body {
    background-color: #f4f6f9;
    font-family: "Poppins", sans-serif;
}
.card {
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}
.card-header {
    background: linear-gradient(135deg, #1a6221ff, #1a6221ff);
    color: #fff;
    font-weight: 600;
    border-top-left-radius: 15px;
    border-top-right-radius: 15px;
}
.form-control {
    border-radius: 10px;
    box-shadow: none !important;
}
.form-control:focus {
    border-color: #1a6221ff;
}
.btn-primary {
    border-radius: 10px;
    padding: 8px 0;
}
.input-group-text {
    background: #e9ecef;
    border-radius: 10px 0 0 10px;
}
</style>
</head>
<body>

<div class="container">
  <div class="row justify-content-center mt-5">
    <div class="col-md-5">
      <div class="card">
        <div class="card-header text-center py-3">
          <h4><i class="bi bi-person-badge-fill"></i> Login Mahasiswa</h4>
        </div>
        <div class="card-body p-4">
          <?php if(isset($_GET['error'])): ?>
            <div class="alert alert-danger"><i class="bi bi-exclamation-circle"></i> <?= htmlspecialchars($_GET['error']); ?></div>
          <?php endif; ?>

          <form action="proses_login.php" method="post" onsubmit="return cekNIM()">
            <div class="mb-3 input-group">
              <span class="input-group-text"><i class="bi bi-person-fill"></i></span>
              <input type="text" name="nim" id="nim" class="form-control" placeholder="Masukkan NIM" required>
            </div>

            <div class="mb-3 input-group">
              <span class="input-group-text"><i class="bi bi-lock-fill"></i></span>
              <input type="password" name="password" class="form-control" placeholder="Masukkan Password" required>
            </div>

           <button class="btn w-100" style="background-color: green; border: none; color: white;">
  <i class="bi bi-box-arrow-in-right"></i> Masuk
</button>


          <hr>
          <div class="text-center">
            <a href="admin/login_admin.php" class="small text-muted"><i class="bi bi-shield-lock"></i> Login Admin</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
function cekNIM() {
    const nim = document.getElementById('nim').value.trim();
    const regex = /^[0-9]+$/; // hanya angka
    if (!regex.test(nim)) {
        alert("NIM hanya boleh berisi angka tanpa huruf atau simbol!");
        return false;
    }
    return true;
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
