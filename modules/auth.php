<?php
function loginUser($db, $username, $password)
{
    if (!$db || !($db instanceof mysqli)) {
        return "DB_ERROR";
    }

    if (empty($username) || empty($password)) {
        return "EMPTY";
    }

    $stmt = mysqli_prepare($db, "SELECT * FROM db_user WHERE username=? AND status='1' AND hapus='0' LIMIT 1");

    if (!$stmt) {
        return "DB_ERROR";
    }

    mysqli_stmt_bind_param($stmt, "s", $username);
    mysqli_stmt_execute($stmt);
    $result = mysqli_stmt_get_result($stmt);

    if (!$result || mysqli_num_rows($result) == 0) {
        return "NOT_FOUND";
    }

    $row = mysqli_fetch_assoc($result);
    $password_db = $row['password'];
    $user_id = $row['id'];

    if (password_verify($password, $password_db)) {
        return "LOGIN_SUCCESS";
    }

    if ($password === $password_db) {

        $newHash = password_hash($password, PASSWORD_DEFAULT);
        $update = mysqli_prepare($db, "UPDATE db_user SET password=? WHERE id=?");

        if ($update) {
            mysqli_stmt_bind_param($update, "si", $newHash, $user_id);
            mysqli_stmt_execute($update);
        }

        return "PLAINTEXT_SUCCESS";
    }

    return "WRONG_PASSWORD";
}

