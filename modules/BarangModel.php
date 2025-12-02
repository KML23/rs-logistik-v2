<?php
// ==========================
// MODEL LOGIC FOR UNIT TEST
// ==========================

function searchBarang($db, $keyword)
{
    if (!$db || !($db instanceof mysqli)) {
        return "DB_ERROR";
    }

    $keyword = mysqli_real_escape_string($db, $keyword);

    $sql = "SELECT db.*, jb.nama_jenis, sb.nama_satuan 
            FROM gl_data_barang db
            LEFT JOIN gl_jenis_barang jb ON db.id_gl_jenis_barang = jb.id
            LEFT JOIN gl_satuan_barang sb ON db.id_gl_satuan_barang = sb.id
            WHERE db.hapus = 0 
            AND (db.nama_barang LIKE '%$keyword%' 
             OR jb.nama_jenis LIKE '%$keyword%' 
             OR sb.nama_satuan LIKE '%$keyword%')";

    $result = mysqli_query($db, $sql);

    if (!$result) {
        return "QUERY_ERROR";
    }

    $rows = [];
    while ($row = mysqli_fetch_assoc($result)) {
        $rows[] = $row;
    }

    return $rows; // array
}

function getBarangById($db, $id)
{
    // Validasi koneksi
    if (!$db instanceof mysqli) {
        return "DB_ERROR";
    }

    // Jika id kosong → langsung null
    if (empty($id)) {
        return null;
    }

    $id = mysqli_real_escape_string($db, $id);

    $sql = "SELECT * FROM gl_data_barang WHERE id='$id' AND hapus = 0";

    $result = mysqli_query($db, $sql);

    if (!$result || mysqli_num_rows($result) == 0) {
        return null;
    }

    return mysqli_fetch_assoc($result);
}


function simpanBarang($db, $mode, $data)
{
    if (!$db || !($db instanceof mysqli)) {
        return "DB_ERROR";
    }

    $nama = trim($data['nama_barang'] ?? "");
    if (strlen($nama) < 1) return "INVALID_NAMA";
    if (strlen($nama) > 100) return "NAMA_TOO_LONG";

    // Escape
    $nama = mysqli_real_escape_string($db, $nama);
    $jenis = mysqli_real_escape_string($db, $data['id_gl_jenis_barang']);
    $satuan = mysqli_real_escape_string($db, $data['id_gl_satuan_barang']);
    $status = mysqli_real_escape_string($db, $data['status']);

    if ($mode === "tambah") {
        $sql = "INSERT INTO gl_data_barang 
                (nama_barang, id_gl_jenis_barang, id_gl_satuan_barang, status, hapus, tgl_insert, user_update)
                VALUES ('$nama', '$jenis', '$satuan', '$status', 0, NOW(), 'admin')";
    } else if ($mode === "edit") {
        $id = mysqli_real_escape_string($db, $data['pid']);
        $sql = "UPDATE gl_data_barang SET 
                nama_barang='$nama', 
                id_gl_jenis_barang='$jenis',
                id_gl_satuan_barang='$satuan',
                status='$status',
                tgl_update=NOW(),
                user_update='admin'
                WHERE id='$id'";
    } else {
        return "INVALID_MODE";
    }

    return mysqli_query($db, $sql) ? "SUCCESS" : "FAILED";
}

function hapusBarang($db, $id)
{
    if (!$db || !($db instanceof mysqli)) {
        return "DB_ERROR";
    }

    $id = mysqli_real_escape_string($db, $id);

    $sql = "UPDATE gl_data_barang 
            SET hapus=1, tgl_update=NOW(), user_update='admin'
            WHERE id='$id'";

    return mysqli_query($db, $sql) ? "SUCCESS" : "FAILED";
}
