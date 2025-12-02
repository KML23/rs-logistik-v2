<?php
require_once "setting/kon.php";
require_once "auth.php";
session_start();

if (isset($_POST["login"])) {

    $username = $_POST["username"];
    $password = $_POST["password"];

    $result = loginUser($db_result, $username, $password);

    switch ($result) {

        case "EMPTY":
            $_SESSION["ss_ket"] = "Username dan Password harus diisi!";
            break;

        case "NOT_FOUND":
            $_SESSION["ss_ket"] = "Username tidak ditemukan atau akun belum aktif!";
            break;

        case "LOGIN_SUCCESS":
            $_SESSION["ss_user"]  = $username;
            $_SESSION["ss_id"]    = 1; // nanti diganti
            header("Location: home.php?pages=home");
            exit;

        case "PLAINTEXT_SUCCESS":
            $_SESSION["ss_user"]  = $username;
            $_SESSION["ss_id"]    = 1;
            header("Location: home.php?pages=home");
            exit;

        case "WRONG_PASSWORD":
            $_SESSION["ss_ket"] = "Password salah!";
            break;
    }

    header("Location: ./");
    exit;
}
?>
