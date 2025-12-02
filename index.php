<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);

require_once 'setting/kon.php';

session_start();

$ss_user = $_SESSION["ss_user"] ?? null;
$ss_id   = $_SESSION["ss_id"]   ?? null;

if(!empty($ss_user) && !empty($ss_id)){
	header("Location:home.php?pages=home");
    exit;
}else{

if (isset($_POST["login"])) {
    $username = trim($_POST["username"]);
    $password = trim($_POST["password"]);

    if (empty($username) || empty($password)) {
        $_SESSION["ss_ket"] = "Username dan Password harus diisi!";
        header("Location:./");
        exit;
    } else {
        $stmt = mysqli_prepare($db_result, "SELECT * FROM db_user WHERE username = ? AND status='1' AND hapus='0' LIMIT 1");
        mysqli_stmt_bind_param($stmt, "s", $username);
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);

        if ($result && mysqli_num_rows($result) > 0) {
            $fdata = mysqli_fetch_assoc($result);
            $password_from_db = $fdata['password'];
            $user_id = $fdata['id'];
            
            $login_success = false;

            if (password_verify($password, $password_from_db)) {
                $login_success = true;
            } 
            elseif ($password === $password_from_db) {
                $login_success = true;

                $new_hashed_password = password_hash($password, PASSWORD_DEFAULT);
                $update_stmt = mysqli_prepare($db_result, "UPDATE db_user SET password = ? WHERE id = ?");
                mysqli_stmt_bind_param($update_stmt, "si", $new_hashed_password, $user_id);
                mysqli_stmt_execute($update_stmt);
            }

            if ($login_success) {
                $_SESSION["ss_user"]  = $fdata['username'];
                $_SESSION["ss_id"]    = $fdata['id'];
                $_SESSION["ss_level"] = $fdata['level_user'];
                $_SESSION["ss_nama"]  = $fdata['nama_user'];
                header("Location: home.php?pages=home");
                exit;
            } else {
                $_SESSION["ss_ket"] = "Username atau Password salah!";
                header("Location:./");
                exit;
            }
        } else {
            $_SESSION["ss_ket"] = "Username tidak ditemukan atau akun belum aktif!";
            header("Location:./");
            exit;
        }
        mysqli_stmt_close($stmt);
    }
}

// Proses Register
if (isset($_POST["register"])) {
    $username       = trim($_POST["username"]);
    $password       = trim($_POST["password"]);
    $confirm        = trim($_POST["confirm_password"]);
    $email          = trim($_POST["email"]);
    $nama_user      = trim($_POST["fullname"]);

    // Validasi input lebih ketat
    if (empty($username) || empty($password) || empty($confirm) || empty($email) || empty($nama_user)) {
        $_SESSION["ss_ket"] = "Semua field harus diisi!";
        header("Location:./?action=register");
        exit;
    }

    // Validasi username
    if (strlen($username) < 3) {
        $_SESSION["ss_ket"] = "Username minimal 3 karakter!";
        header("Location:./?action=register");
        exit;
    }

    if (!preg_match('/^[a-zA-Z0-9_]+$/', $username)) {
        $_SESSION["ss_ket"] = "Username hanya boleh mengandung huruf, angka, dan underscore!";
        header("Location:./?action=register");
        exit;
    }

    // Validasi password
    if ($password !== $confirm) {
        $_SESSION["ss_ket"] = "Password dan Konfirmasi Password tidak cocok!";
        header("Location:./?action=register");
        exit;
    }

    if (strlen($password) < 6) {
        $_SESSION["ss_ket"] = "Password minimal 6 karakter!";
        header("Location:./?action=register");
        exit;
    }

    // Validasi email
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $_SESSION["ss_ket"] = "Format email tidak valid!";
        header("Location:./?action=register");
        exit;
    }

    // Escape input
    $username  = mysqli_real_escape_string($db_result, $username);
    $email     = mysqli_real_escape_string($db_result, $email);
    $nama_user = mysqli_real_escape_string($db_result, $nama_user);

    // Cek apakah username sudah ada
    $check_user = mysqli_query($db_result, "SELECT id FROM db_user WHERE username = '$username'");
    if (!$check_user) {
        $_SESSION["ss_ket"] = "Terjadi kesalahan sistem!";
        header("Location:./?action=register");
        exit;
    }

    if (mysqli_num_rows($check_user) > 0) {
        $_SESSION["ss_ket"] = "Username sudah digunakan!";
        header("Location:./?action=register");
        exit;
    }

    // Cek apakah email sudah ada (disimpan di field no_telp)
    $check_email = mysqli_query($db_result, "SELECT id FROM db_user WHERE no_telp = '$email'");
    if (!$check_email) {
        $_SESSION["ss_ket"] = "Terjadi kesalahan sistem!";
        header("Location:./?action=register");
        exit;
    }

    if (mysqli_num_rows($check_email) > 0) {
        $_SESSION["ss_ket"] = "Email sudah digunakan!";
        header("Location:./?action=register");
        exit;
    }

    // Hash password
    $hashed_password = password_hash($password, PASSWORD_DEFAULT);
    
    // Generate keyuser (opsional, bisa digunakan untuk verifikasi email)
    $keyuser = md5(uniqid(rand(), true));

	// Menentukan nilai default baru untuk pendaftaran
	$default_id_pegawai = 0; // Default sebagai bukan pegawai
	$default_level = 1;      // Default level untuk pengguna biasa
	$default_status = 1;     // Default status langsung aktif

	// Insert user baru dengan nilai default yang sudah ditentukan
	$insert_query = "INSERT INTO db_user
					(username, password, no_telp, nama_user, id_pegawai, level_user, status, hapus, keyuser, tgl_insert)
					VALUES
					('$username', '$hashed_password', '$email', '$nama_user', '$default_id_pegawai', '$default_level', '$default_status', 0, '$keyuser', NOW())";

    if (mysqli_query($db_result, $insert_query)) {
        $_SESSION["ss_ket"] = "Pendaftaran berhasil! Akun menunggu aktivasi admin.";
        header("Location:./");
        exit;
    } else {
        $_SESSION["ss_ket"] = "Pendaftaran gagal! Silakan coba lagi. Error: " . mysqli_error($db_result);
        header("Location:./?action=register");
        exit;
    }
}
?>

<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<title>Rumah Sakit Universitas Muhammadiyah Malang</title>
	<meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
	<meta name="robots" content="noindex, nofollow">

	<link rel="stylesheet" href="bootstrap/css/bootstrap.min.css">
	<link rel="stylesheet" href="bootstrap/css/font-awesome.min.css">
	<link rel="stylesheet" href="dist/css/AdminLTE.min.css">
	<link rel="stylesheet" href="plugins/iCheck/square/blue.css">
	<style>
		body {
			font-family: Arial, sans-serif;
			background-color: #D2D6DE;
			margin: 0;
			padding: 0;
			display: flex;
			justify-content: center;
			align-items: center;
			min-height: 100vh;
		}

		.login-box {
			background: white;
			padding: 30px;
			border-radius: 10px;
			box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
			width: 100%;
			max-width: 400px;
			margin: 20px;
		}

		h2 {
			text-align: center;
			color: #2c3e50;
			margin-bottom: 20px;
		}

		.form-group {
			margin-bottom: 15px;
		}

		label {
			display: block;
			margin-bottom: 5px;
			color: #34495e;
			font-weight: bold;
		}

		input[type="text"],
		input[type="password"],
		input[type="email"] {
			width: 100%;
			padding: 10px;
			border: 1px solid #bdc3c7;
			border-radius: 5px;
			box-sizing: border-box;
			font-size: 14px;
		}

		input:focus {
			border-color: #3498db;
			outline: none;
			box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
		}

		button {
			width: 100%;
			padding: 12px;
			background-color: #3498db;
			color: white;
			border: none;
			border-radius: 5px;
			cursor: pointer;
			font-size: 16px;
			font-weight: bold;
			transition: background-color 0.3s;
		}

		button:hover {
			background-color: #2980b9;
		}

		.switch-form {
			text-align: center;
			margin-top: 15px;
			padding-top: 15px;
			border-top: 1px solid #ecf0f1;
		}

		.switch-form a {
			color: #3498db;
			text-decoration: none;
			font-weight: bold;
		}

		.switch-form a:hover {
			text-decoration: underline;
		}

		.alert {
			padding: 12px;
			border-radius: 5px;
			margin-bottom: 15px;
			font-size: 14px;
		}

		.alert-error {
			background-color: #f8d7da;
			color: #721c24;
			border: 1px solid #f5c6cb;
		}

		.alert-success {
			background-color: #d4edda;
			color: #155724;
			border: 1px solid #c3e6cb;
		}

		.password-container {
            position: relative;
        }
        .toggle-password {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #777;
        }


	</style>
</head>

<body>
		<div class="login-logo">
		<div class="fleft marginright10"><img src="images/hospital.png" alt="logo" width="130"/></div>
		<div class="align-left"><b>Rumah Sakit Umum <br>Universitas Muhammadiyah Malang</b></div>
		<div class="clearfix"></div>
	</div>
	<div class="login-box">


		<?php if (isset($_SESSION["ss_ket"])): ?>
			<div class="alert <?php echo (strpos($_SESSION["ss_ket"], 'berhasil') !== false || strpos($_SESSION["ss_ket"], 'sukses') !== false) ? 'alert-success' : 'alert-error'; ?>">
				<?php echo htmlspecialchars($_SESSION["ss_ket"]); ?>
			</div>
			<?php unset($_SESSION["ss_ket"]); ?>
		<?php endif; ?>

		<?php if (!isset($_GET['action']) || $_GET['action'] == 'login'): ?>
			<!-- Form Login -->
			<h2><b>Login</b></h2>
			<form method="POST" action="">
				<div class="form-group">
					<label for="username">Username:</label>
					<input type="text" id="username" name="username" required value="<?php echo isset($_POST['username']) ? htmlspecialchars($_POST['username']) : ''; ?>">
				</div>
				<div class="form-group">
					<label for="password">Password:</label>
					<div class="password-container">
						<input type="password" id="password" name="password" required>
						<i class="fas fa-eye toggle-password"></i>
					</div>
				</div>
				<button type="submit" name="login">Login</button>
			</form>
			<div class="switch-form">
				<p>Belum punya akun? <a href="?action=register">Daftar di sini</a></p>
			</div>
		<?php else: ?>
			<!-- Form Register -->
			<h2><b>Register</b></h2>
			<form method="POST" action="">
				<div class="form-group">
					<label for="fullname">Nama Lengkap:</label>
					<input type="text" id="fullname" name="fullname" required value="<?php echo isset($_POST['fullname']) ? htmlspecialchars($_POST['fullname']) : ''; ?>">
				</div>	
				<div class="form-group">
					<label for="email">Email:</label>
					<input type="email" id="email" name="email" required value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>">
				</div>
				<div class="form-group">
					<label for="username">Username:</label>
					<input type="text" id="username" name="username" required value="<?php echo isset($_POST['username']) ? htmlspecialchars($_POST['username']) : ''; ?>">
				</div>
				<div class="form-group">
					<label for="password_reg">Password:</label>
					<div class="password-container">
						<input type="password" id="password_reg" name="password" required>
						<i class="fas fa-eye toggle-password"></i>
					</div>
				</div>
				<div class="form-group">
					<label for="confirm_password">Konfirmasi Password:</label>
					<div class="password-container">
						<input type="password" id="confirm_password" name="confirm_password" required>
						<i class="fas fa-eye toggle-password"></i>
					</div>
				</div>
				<button type="submit" name="register">Daftar</button>
			</form>
			<div class="switch-form">
				<p>Sudah punya akun? <a href="./">Login di sini</a></p>
			</div>
		<?php endif; ?>
	</div>

	<!-- jQuery dan Bootstrap JS -->
	<script src="plugins/jQuery/jQuery-3.3.1.js"></script>
	<script src="bootstrap/js/bootstrap.min.js"></script>
	<script>
	document.addEventListener('DOMContentLoaded', function() {
		// Validasi konfirmasi password
		const registerForm = document.querySelector('form button[name="register"]');
		if (registerForm) {
			registerForm.closest('form').addEventListener('submit', function(e) {
				const password = this.querySelector('input[name="password"]');
				const confirmPassword = this.querySelector('input[name="confirm_password"]');
				
				if (password && confirmPassword && password.value !== confirmPassword.value) {
					e.preventDefault();
					alert('Password dan Konfirmasi Password tidak cocok!');
					confirmPassword.focus();
				}
			});
		}

		// === FITUR SHOW/HIDE PASSWORD ===
		const togglePasswordIcons = document.querySelectorAll('.toggle-password');

		togglePasswordIcons.forEach(icon => {
			icon.addEventListener('click', function () {
				// Ambil input password di elemen parent terdekat
				const input = this.previousElementSibling;

				if (input.type === "password") {
					input.type = "text";
					this.classList.remove('fa-eye');
					this.classList.add('fa-eye-slash');
				} else {
					input.type = "password";
					this.classList.remove('fa-eye-slash');
					this.classList.add('fa-eye');
				}
			});
		});
	});
	</script>

</body>
</html>
<?php
unset($_SESSION["ss_ket"]);
	}
?>