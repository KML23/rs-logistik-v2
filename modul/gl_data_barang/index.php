<?php
if (preg_match("/\bindex.php\b/i", $_SERVER['REQUEST_URI'])) {
    exit;
} else {
    switch ($act) {
        default:
            $gname = isset($_GET['gname']) ? mysqli_real_escape_string($db_result, $_GET['gname']) : '';

            $sqld = "SELECT db.*, jb.nama_jenis, sb.nama_satuan 
                     FROM gl_data_barang db
                     LEFT JOIN gl_jenis_barang jb ON db.id_gl_jenis_barang = jb.id
                     LEFT JOIN gl_satuan_barang sb ON db.id_gl_satuan_barang = sb.id
                     WHERE db.hapus = 0 
                     AND (db.nama_barang LIKE '%$gname%' OR jb.nama_jenis LIKE '%$gname%' OR sb.nama_satuan LIKE '%$gname%')";
            $data = mysqli_query($db_result, $sqld);
            $ndata = mysqli_num_rows($data);

            if ($ndata > 0) {
                $no = 0;
                $td_table = '';
                while ($fdata = mysqli_fetch_assoc($data)) {
                    extract($fdata);
                    $no++;

                    $btn_edit = "<a href=\"$link_back&act=input&gket=edit&gid=$id\" class=\"btn btn-xs btn-success\">Edit</a>";
                    $btn_hapus = "<a href=\"$link_back&act=hapus&gid=$id\" onclick=\"return confirm('Apakah Anda Yakin Menghapus Data ini?');\" class=\"btn btn-xs btn-danger\">Hapus</a>";
                    
                    $nama_status = ($status == 1) ? 'Aktif' : 'Tidak Aktif';
                    $btn_status = "<span class=\"badge bg-" . ($status == 1 ? 'green' : 'red') . "\">$nama_status</span>";

                    $td_table .= "<tr>
                        <td>$no</td>
                        <td>$nama_barang</td>
                        <td>$nama_jenis</td> 
                        <td>$nama_satuan</td> 
                        <td>" . (int)$jml_stok_gudang . "</td>
                        <td>$btn_status</td>
                        <td>$btn_edit $btn_hapus</td>
                    </tr>";
                }
            }
            echo "<div class=\"row\">
                <div class=\"col-md-12\">
                    <div class='box box-primary'>
                        <div class=\"box-header border-bottom1\">
                            <h3 class=\"box-title\">Pencarian</h3>
                        </div>
                        <div class=\"box-body\">
                            <form role=\"form\" class=\"form-horizontal\" method=\"get\">
                                <input name=\"pages\" type=\"hidden\" value=\"$pages\" />
                                <div class=\"form-group\">
                                    <label class=\"col-sm-2 control-label text-left\">Cari Data Barang</label>
                                    <div class=\"col-sm-3\">
                                        <input type=\"text\" class=\"form-control\" name=\"gname\" value=\"$gname\" placeholder=\"Nama, Jenis, dan Satuan Barang\">
                                    </div>
                                </div>
                                <div class=\"form-group\">
                                    <div class=\"col-sm-offset-1 col-sm-5\">
                                        <button type=\"submit\" class=\"btn bg-maroon\"><i class=\"fa fa-search\"></i> Cari</button>
                                        <a href=\"$link_back\" class=\"btn btn-info\"><i class=\"fa fa-refresh\"></i> Refresh</a>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>";

            echo "<div class=\"row\">
                <div class=\"col-md-12\">
                    <div class='box box-primary'>
                        <div class=\"box-header border-bottom1\">
                            <h3 class=\"box-title\">Data Barang</h3>
                        </div>
                        <div class=\"box-body\">
                        <a href=\"$link_back&act=input&gket=tambah\" class=\"btn btn-primary\"><i class=\"fa fa-plus\"></i> Tambah Barang</a>
                            <div class=\"clearfix\"></div><br />
                            <div class=\"table-responsive\">
                                <table id=\"dttable\" class=\"table table-bordered table-hover\">
                                    <thead>
                                        <tr>
                                            <th width=\"50\">No</th>
                                            <th>Nama Barang</th>
                                            <th>Jenis Barang</th>
                                            <th>Satuan Barang</th>
                                            <th>Jumlah Stok</th>
                                            <th width=\"50\">Status</th>
                                            <th width=\"150\">Aksi</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        $td_table
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>";
            break;
    // Menambah atau Mengedit Data Barang
    case "input":
        if ($gket == "tambah" && $lmn[$idsmenu][1] == 1) {
            $judul = "Tambah Data Barang";
        } elseif ($gket == "edit" && $lmn[$idsmenu][2] == 1) {
            $judul = "Edit Data Barang";

            $sqld = "SELECT db.*, jb.nama_jenis, sb.nama_satuan 
                    FROM gl_data_barang db
                    LEFT JOIN gl_jenis_barang jb ON db.id_gl_jenis_barang = jb.id
                    LEFT JOIN gl_satuan_barang sb ON db.id_gl_satuan_barang = sb.id
                    WHERE db.id = \"$gid\" AND db.hapus = 0";
            $data = mysqli_query($db_result, $sqld);
            $ndata = mysqli_num_rows($data);

            if ($ndata > 0) {
                $fdata = mysqli_fetch_assoc($data);
                extract($fdata);
                $edit = "<input name=\"pid\" type=\"hidden\" value=\"$id\" />";
            }
        }

        // Query untuk mengambil data jenis barang dan satuan barang
        $query_jenis_barang = mysqli_query($db_result, "SELECT * FROM gl_jenis_barang WHERE hapus = 0");
        $query_satuan_barang = mysqli_query($db_result, "SELECT * FROM gl_satuan_barang WHERE hapus = 0");

        if ($ndata > 0 || $gket == "tambah") {
            echo "<div class=\"row\">
                <div class=\"col-md-12\">
                    <div class='box box-primary'>
                        <div class=\"box-header border-bottom1\">
                            Data &raquo; $judul
                        </div>
                        <div class=\"box-body\">
                            <form role=\"form\" class=\"form-horizontal\" method=\"post\" action=\"$link_back&act=proses&gket=$gket\">
                                <div class=\"form-group\">
                                    <label class=\"col-sm-2 text-left\"><b>Nama Barang</b></label>
                                    <div class=\"col-sm-3\">
                                        <input type=\"text\" class=\"form-control\" name=\"nama_barang\" value=\"$nama_barang\" required />
                                    </div>
                                </div>
                                <div class=\"form-group\">
                                    <label class=\"col-sm-2 text-left\"><b>Jenis Barang</b></label>
                                    <div class=\"col-sm-3\">
                                        <select name=\"id_gl_jenis_barang\" class=\"form-control\" required>
                                            <option value=\"\">-- Pilih Jenis Barang --</option>";
                                            while ($jenis = mysqli_fetch_assoc($query_jenis_barang)) {
                                                $selected = ($jenis['id'] == $id_gl_jenis_barang) ? 'selected' : '';
                                                echo "<option value=\"{$jenis['id']}\" $selected>{$jenis['nama_jenis']}</option>";
                                            }
                                        echo "</select>
                                    </div>
                                </div>
                                <div class=\"form-group\">
                                    <label class=\"col-sm-2 text-left\"><b>Satuan Barang</b></label>
                                    <div class=\"col-sm-3\">
                                        <select name=\"id_gl_satuan_barang\" class=\"form-control\" required>
                                            <option value=\"\">-- Pilih Satuan Barang --</option>";
                                            while ($satuan = mysqli_fetch_assoc($query_satuan_barang)) {
                                                $selected = ($satuan['id'] == $id_gl_satuan_barang) ? 'selected' : '';
                                                echo "<option value=\"{$satuan['id']}\" $selected>{$satuan['nama_satuan']}</option>";
                                            }
                                        echo "</select>
                                    </div>
                                </div>
                                <div class=\"form-group\">
                                    <label class=\"col-sm-2 text-left\"><b>Status</b></label>
                                    <div class=\"col-sm-3\">
                                        <select name=\"status\" class=\"form-control\" required>
                                            <option value=\"1\" " . ($status == 1 ? 'selected' : '') . ">Aktif</option>
                                            <option value=\"2\" " . ($status == 2 ? 'selected' : '') . ">Tidak Aktif</option>
                                        </select>
                                    </div>
                                </div>
                                <div class=\"form-group\">
                                    <div class=\"col-sm-offset-1 col-sm-5\">
                                        $edit
                                        <a href=\"$link_back\" class=\"btn bg-navy\"><i class=\"fa fa-caret-left\"></i> Kembali</a>
                                        <button type=\"submit\" class=\"btn btn-success\"><i class=\"fa fa-save\"></i> Simpan</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>";
                ?>
                            <script>
                                document.addEventListener('DOMContentLoaded', function() {
                                    const namaBarangInput = document.getElementById('nama_barang_input');
                                    const charCountHelper = document.getElementById('char_count_helper');
                                    const maxChars = 100;

                                    function updateCharCount() {
                                        const currentLength = namaBarangInput.value.length;
                                        charCountHelper.textContent = currentLength + ' / ' + maxChars + ' karakter';

                                        if (currentLength > maxChars) {
                                            charCountHelper.style.color = 'red';
                                        } else {
                                            charCountHelper.style.color = '#737373'; // Warna default text-muted
                                        }
                                    }

                                    // Panggil saat halaman dimuat (jika ada value dari mode edit)
                                    updateCharCount();

                                    // Panggil setiap kali ada input
                                    namaBarangInput.addEventListener('input', updateCharCount);
                                });
                            </script>
                            <?php
        } else {
            echo "<div class=\"alert alert-warning\">Data Tidak Ditemukan</div>";
            echo "<meta http-equiv=\"refresh\" content=\"2;url=$link_back\">";
        }
        break;


        case "proses":

            if (count($_POST) > 0) {

                $error_message = '';

                // Ambil nama barang dan trim
                $nama_barang_trimmed = isset($_POST['nama_barang']) ? trim($_POST['nama_barang']) : '';
                $current_length = strlen($nama_barang_trimmed);

                // ===== VALIDASI SERVER =====
                if ($current_length < 1) {
                    $error_message = "Validasi Gagal! Nama Barang tidak boleh kosong.";
                } 
                elseif ($current_length > 100) {
                    $error_message = "Validasi Gagal! Nama Barang tidak boleh melebihi 100 karakter.";
                }

                // Jika validasi gagal → tampilkan error dan kembalikan ke form input
                if (!empty($error_message)) {

                    $nket = "<div class='alert alert-danger'>$error_message</div>";

                    // Redirect otomatis kembali ke form input
                    $redirect_url = "$link_back&act=input";

                    // Jika sedang edit, sertakan id barang
                    if ($gket == 'edit' && isset($_POST['pid'])) {
                        $redirect_url .= "&gket=edit&gid=" . $_POST['pid'];
                    } else {
                        $redirect_url .= "&gket=tambah";
                    }

                    echo "$nket
                    <meta http-equiv='refresh' content='3;url=$redirect_url'>";
                    break; // STOP eksekusi
                }

                // Escape input
                $nama_barang = mysqli_real_escape_string($db_result, $_POST['nama_barang']);
                $id_gl_jenis_barang = mysqli_real_escape_string($db_result, $_POST['id_gl_jenis_barang']);
                $id_gl_satuan_barang = mysqli_real_escape_string($db_result, $_POST['id_gl_satuan_barang']);
                $status = mysqli_real_escape_string($db_result, $_POST['status']);

                // ===== TAMBAH DATA =====
                if ($gket == "tambah" && $lmn[$idsmenu][1] == 1) {

                    $query = "INSERT INTO gl_data_barang 
                                (nama_barang, id_gl_jenis_barang, id_gl_satuan_barang, status, hapus, tgl_insert, user_update)
                            VALUES 
                                ('$nama_barang', '$id_gl_jenis_barang', '$id_gl_satuan_barang', '$status', 0, NOW(), 'admin')";

                    $exec = mysqli_query($db_result, $query);
                    $nket = ($exec)
                        ? "<div class='alert alert-success'>Data Berhasil Ditambah</div>"
                        : "<div class='alert alert-danger'>Data Gagal Ditambah</div>";
                }

                // ===== EDIT DATA =====
                elseif ($gket == "edit" && $lmn[$idsmenu][2] == 1) {

                    $pid = mysqli_real_escape_string($db_result, $_POST['pid']);

                    $query = "UPDATE gl_data_barang SET 
                                nama_barang = '$nama_barang',
                                id_gl_jenis_barang = '$id_gl_jenis_barang',
                                id_gl_satuan_barang = '$id_gl_satuan_barang',
                                status = '$status',
                                tgl_update = NOW(),
                                user_update = 'admin'
                            WHERE id = '$pid'";

                    $exec = mysqli_query($db_result, $query);
                    $nket = ($exec)
                        ? "<div class='alert alert-success'>Data Berhasil Dirubah</div>"
                        : "<div class='alert alert-danger'>Data Gagal Dirubah</div>";
                }

                // Jika tidak memenuhi kondisi tambah/edit
                else {
                    $nket = "<div class='alert alert-danger'>Aksi tidak valid!</div>";
                }
            }

            // Redirect kembali ke halaman daftar data barang
            echo "$nket
            <meta http-equiv='refresh' content='2;url=$link_back'>";
            
            break;

        // Menghapus Data Barang
        case "hapus":
            if ($lmn[$idsmenu][3] == 1) {
                $inp = "UPDATE gl_data_barang SET hapus = 1, tgl_update = NOW(), user_update = 'admin' WHERE id = \"$gid\"";
                $upd = mysqli_query($db_result, $inp);
                $nket = ($upd) ? "<div class=\"alert alert-success\">Data Berhasil Dihapus</div>" : "<div class=\"alert alert-danger\">Data Gagal Dihapus</div>";
            } else {
                $nket = "<div class=\"alert alert-warning\">Anda Tidak Memiliki Akses</div>";
            }

            echo "$nket
            <meta http-equiv=\"refresh\" content=\"2;url=$link_back\">";
            break;
    }
}
?>
