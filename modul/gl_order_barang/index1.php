<?php
// Mencegah akses langsung ke file jika dipanggil via URI
if (preg_match("/\bindex.php\b/i", $_SERVER['REQUEST_URI'])) {
    exit;
}

// Ambil aksi dari URL, default-nya adalah menampilkan halaman utama laporan
$act = isset($_GET['act']) ? $_GET['act'] : 'default';

// ================================================================= //
// TAHAP 1: AMBIL SEMUA PARAMETER FILTER DARI URL (METHOD GET)       //
// Ini digunakan oleh semua 'case' di bawah ini
// ================================================================= //

// Atur filter tanggal, default-nya adalah bulan berjalan saat ini
$g_tgl_awal = isset($_GET['g_tgl_awal']) && !empty($_GET['g_tgl_awal']) ? $_GET['g_tgl_awal'] : date('Y-m-01');
$g_tgl_akhir = isset($_GET['g_tgl_akhir']) && !empty($_GET['g_tgl_akhir']) ? $_GET['g_tgl_akhir'] : date('Y-m-t');

// Filter lainnya
$g_jenis_transaksi = isset($_GET['g_jenis_transaksi']) ? $_GET['g_jenis_transaksi'] : ''; // '' berarti semua
$g_barang = isset($_GET['g_barang']) ? trim($_GET['g_barang']) : '';
$g_pihak = isset($_GET['g_pihak']) ? trim($_GET['g_pihak']) : ''; // Untuk mencari Supplier atau Unit

// Buat string query parameter untuk digunakan di link export agar filter tetap terbawa
$export_query_string = http_build_query([
    'g_tgl_awal' => $g_tgl_awal,
    'g_tgl_akhir' => $g_tgl_akhir,
    'g_jenis_transaksi' => $g_jenis_transaksi,
    'g_barang' => $g_barang,
    'g_pihak' => $g_pihak
]);


// Logika utama berdasarkan Aksi (act)
switch ($act) {
    // ================================================================= //
    // AKSI UNTUK EXPORT (CSV, EXCEL, PDF)                               //
    // ================================================================= //

    case 'export_csv':
    case 'export_excel':
        // Query untuk mengambil data (sama seperti di 'default')
        $sql = "SELECT * FROM gl_laporan WHERE 1=1";
        $conditions = []; $params = []; $types = '';
        if (!empty($g_tgl_awal)) { $conditions[] = "tgl_transaksi >= ?"; $params[] = $g_tgl_awal . " 00:00:00"; $types .= 's'; }
        if (!empty($g_tgl_akhir)) { $conditions[] = "tgl_transaksi <= ?"; $params[] = $g_tgl_akhir . " 23:59:59"; $types .= 's'; }
        if (!empty($g_jenis_transaksi)) { $conditions[] = "jenis_transaksi = ?"; $params[] = $g_jenis_transaksi; $types .= 's'; }
        if (!empty($g_barang)) { $conditions[] = "nama_barang LIKE ?"; $params[] = "%" . $g_barang . "%"; $types .= 's'; }
        if (!empty($g_pihak)) { $conditions[] = "(sumber LIKE ? OR tujuan LIKE ?)"; $params[] = "%" . $g_pihak . "%"; $params[] = "%" . $g_pihak . "%"; $types .= 'ss'; }
        if (count($conditions) > 0) { $sql .= " AND " . implode(" AND ", $conditions); }
        $sql .= " ORDER BY tgl_transaksi DESC, id_laporan DESC";
        
        $stmt = mysqli_prepare($db_result, $sql);
        if (!empty($types) && count($params) > 0) { mysqli_stmt_bind_param($stmt, $types, ...$params); }
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);

        // Tentukan nama file dan header berdasarkan jenis export
        $filename = "Laporan_Mutasi_Stok_" . date('Y-m-d') . ($act == 'export_csv' ? '.csv' : '.xls');
        $content_type = ($act == 'export_csv' ? 'text/csv' : 'application/vnd.ms-excel');

        header('Content-Type: ' . $content_type);
        header('Content-Disposition: attachment; filename="' . $filename . '"');
        
        $output = fopen('php://output', 'w');

        // Tulis header kolom
        fputcsv($output, [
            'Tgl Transaksi', 'Jenis', 'No. Referensi', 'Nama Barang', 
            'Sumber', 'Tujuan', 'Jumlah', 'Harga Beli', 'Total Nilai'
        ]);

        // Tulis data baris
        while ($row = mysqli_fetch_assoc($result)) {
            fputcsv($output, [
                date('Y-m-d H:i', strtotime($row['tgl_transaksi'])),
                $row['jenis_transaksi'],
                $row['no_referensi'],
                $row['nama_barang'],
                $row['sumber'],
                $row['tujuan'],
                number_format($row['jumlah'], 2, '.', ''),
                number_format($row['harga'], 2, '.', ''),
                number_format($row['total_nilai'], 2, '.', '')
            ]);
        }
        fclose($output);
        exit; // Hentikan eksekusi script setelah file di-generate

    case 'export_pdf':
        // Menggunakan pendekatan "Print to PDF"
        $sql = "SELECT * FROM gl_laporan WHERE 1=1";
        $conditions = []; $params = []; $types = '';
        if (!empty($g_tgl_awal)) { $conditions[] = "tgl_transaksi >= ?"; $params[] = $g_tgl_awal . " 00:00:00"; $types .= 's'; }
        if (!empty($g_tgl_akhir)) { $conditions[] = "tgl_transaksi <= ?"; $params[] = $g_tgl_akhir . " 23:59:59"; $types .= 's'; }
        if (!empty($g_jenis_transaksi)) { $conditions[] = "jenis_transaksi = ?"; $params[] = $g_jenis_transaksi; $types .= 's'; }
        if (!empty($g_barang)) { $conditions[] = "nama_barang LIKE ?"; $params[] = "%" . $g_barang . "%"; $types .= 's'; }
        if (!empty($g_pihak)) { $conditions[] = "(sumber LIKE ? OR tujuan LIKE ?)"; $params[] = "%" . $g_pihak . "%"; $params[] = "%" . $g_pihak . "%"; $types .= 'ss'; }
        if (count($conditions) > 0) { $sql .= " AND " . implode(" AND ", $conditions); }
        $sql .= " ORDER BY tgl_transaksi ASC, id_laporan ASC"; // Urutkan dari terlama untuk PDF
        
        $stmt = mysqli_prepare($db_result, $sql);
        if (!empty($types) && count($params) > 0) { mysqli_stmt_bind_param($stmt, $types, ...$params); }
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);
        ?>
        <!DOCTYPE html>
        <html>
        <head>
            <title>Cetak Laporan Mutasi Stok</title>
            <style>
                body { font-family: Arial, sans-serif; font-size: 10px; }
                table { width: 100%; border-collapse: collapse; }
                th, td { border: 1px solid #ccc; padding: 6px; text-align: left; }
                th { background-color: #f2f2f2; }
                .text-right { text-align: right; }
                h2, p { text-align: center; }
                @media print { .no-print { display: none; } }
            </style>
        </head>
        <body onload="window.print()">
            <h2>Laporan Mutasi Stok</h2>
            <p>
                <strong>Periode:</strong> <?php echo htmlspecialchars(date('d/m/Y', strtotime($g_tgl_awal))); ?> s/d <?php echo htmlspecialchars(date('d/m/Y', strtotime($g_tgl_akhir))); ?><br>
                <em>Dicetak pada: <?php echo date('d/m/Y H:i'); ?></em>
            </p>
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Tgl Transaksi</th>
                        <th>Jenis</th>
                        <th>No. Referensi</th>
                        <th>Nama Barang</th>
                        <th>Sumber</th>
                        <th>Tujuan</th>
                        <th class="text-right">Jumlah</th>
                        <th class="text-right">Harga Beli</th>
                        <th class="text-right">Total Nilai</th>
                    </tr>
                </thead>
                <tbody>
                    <?php 
                    $no = 0;
                    if (mysqli_num_rows($result) > 0) {
                        while ($row = mysqli_fetch_assoc($result)) {
                            $no++;
                            echo '<tr>
                                <td>' . $no . '</td>
                                <td>' . date('d-m-Y H:i', strtotime($row['tgl_transaksi'])) . '</td>
                                <td>' . htmlspecialchars($row['jenis_transaksi']) . '</td>
                                <td>' . htmlspecialchars($row['no_referensi']) . '</td>
                                <td>' . htmlspecialchars($row['nama_barang']) . '</td>
                                <td>' . htmlspecialchars($row['sumber']) . '</td>
                                <td>' . htmlspecialchars($row['tujuan']) . '</td>
                                <td class="text-right">' . number_format($row['jumlah'], 2) . '</td>
                                <td class="text-right">' . ($row['jenis_transaksi'] == 'MASUK' ? number_format($row['harga'], 2) : '-') . '</td>
                                <td class="text-right">' . ($row['jenis_transaksi'] == 'MASUK' ? number_format($row['total_nilai'], 2) : '-') . '</td>
                            </tr>';
                        }
                    } else {
                        echo "<tr><td colspan='10' style='text-align:center;'>Tidak ada data ditemukan untuk periode ini.</td></tr>";
                    }
                    ?>
                </tbody>
            </table>
        </body>
        </html>
        <?php
        exit; // Hentikan script utama

    // ================================================================= //
    // AKSI DEFAULT: MENAMPILKAN HALAMAN UTAMA LAPORAN                   //
    // ================================================================= //
    default:
        // Query untuk mengambil data (sama seperti di atas)
        $sql = "SELECT * FROM gl_laporan WHERE 1=1";
        $conditions = []; $params = []; $types = '';
        if (!empty($g_tgl_awal)) { $conditions[] = "tgl_transaksi >= ?"; $params[] = $g_tgl_awal . " 00:00:00"; $types .= 's'; }
        if (!empty($g_tgl_akhir)) { $conditions[] = "tgl_transaksi <= ?"; $params[] = $g_tgl_akhir . " 23:59:59"; $types .= 's'; }
        if (!empty($g_jenis_transaksi)) { $conditions[] = "jenis_transaksi = ?"; $params[] = $g_jenis_transaksi; $types .= 's'; }
        if (!empty($g_barang)) { $conditions[] = "nama_barang LIKE ?"; $params[] = "%" . $g_barang . "%"; $types .= 's'; }
        if (!empty($g_pihak)) { $conditions[] = "(sumber LIKE ? OR tujuan LIKE ?)"; $params[] = "%" . $g_pihak . "%"; $params[] = "%" . $g_pihak . "%"; $types .= 'ss'; }
        if (count($conditions) > 0) { $sql .= " AND " . implode(" AND ", $conditions); }
        $sql .= " ORDER BY tgl_transaksi DESC, id_laporan DESC";
        
        $stmt = mysqli_prepare($db_result, $sql);
        if (!empty($types) && count($params) > 0) { mysqli_stmt_bind_param($stmt, $types, ...$params); }
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);
        $ndata = mysqli_num_rows($result);

        // Proses hasil query untuk ditampilkan di tabel dan summary
        $td_table = '';
        $total_masuk = 0;
        $total_keluar = 0;
        $no = 0;

        if ($ndata > 0) {
            while ($row = mysqli_fetch_assoc($result)) {
                $no++;
                if ($row['jenis_transaksi'] == 'MASUK') {
                    $total_masuk += $row['jumlah'];
                    $label_jenis = '<span class="label label-success">MASUK</span>';
                    $harga_display = number_format($row['harga'], 2, ',', '.');
                    $total_display = number_format($row['total_nilai'], 2, ',', '.');
                } else {
                    $total_keluar += $row['jumlah'];
                    $label_jenis = '<span class="label label-danger">KELUAR</span>';
                    $harga_display = '-'; // Tidak ada harga untuk barang keluar
                    $total_display = '-';
                }

                $td_table .= '<tr>
                    <td>' . $no . '</td>
                    <td>' . date('d-m-Y H:i', strtotime($row['tgl_transaksi'])) . '</td>
                    <td>' . $label_jenis . '</td>
                    <td>' . htmlspecialchars($row['no_referensi']) . '</td>
                    <td>' . htmlspecialchars($row['nama_barang']) . '</td>
                    <td>' . htmlspecialchars($row['sumber']) . '</td>
                    <td>' . htmlspecialchars($row['tujuan']) . '</td>
                    <td class="text-right">' . number_format($row['jumlah'], 2, ',', '.') . '</td>
                    <td class="text-right">' . $harga_display . '</td>
                    <td class="text-right">' . $total_display . '</td>
                </tr>';
            }
        } else {
            $td_table .= "<tr><td colspan='10' class='text-center'>Tidak ada data mutasi stok yang ditemukan sesuai filter.</td></tr>";
        }
        $stok_net = $total_masuk - $total_keluar;
        ?>

        <div class="row">
            <div class="col-md-12">
                <div class="box box-primary">
                    <div class="box-header with-border">
                        <h3 class="box-title">Filter Laporan Mutasi Stok</h3>
                    </div>
                    <div class="box-body">
                        <form class="form-horizontal" method="get">
                            <input type="hidden" name="pages" value="<?php echo htmlspecialchars($pages); ?>" />
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group"><label class="col-sm-4 control-label">Tanggal Mulai</label><div class="col-sm-8"><input type="date" name="g_tgl_awal" value="<?php echo htmlspecialchars($g_tgl_awal); ?>" class="form-control" /></div></div>
                                    <div class="form-group"><label class="col-sm-4 control-label">Tanggal Selesai</label><div class="col-sm-8"><input type="date" name="g_tgl_akhir" value="<?php echo htmlspecialchars($g_tgl_akhir); ?>" class="form-control" /></div></div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group"><label class="col-sm-4 control-label">Jenis Transaksi</label><div class="col-sm-8">
                                        <select name="g_jenis_transaksi" class="form-control">
                                            <option value="" <?php echo ($g_jenis_transaksi == '') ? 'selected' : ''; ?>>-- Semua Jenis --</option>
                                            <option value="MASUK" <?php echo ($g_jenis_transaksi == 'MASUK') ? 'selected' : ''; ?>>Barang Masuk</option>
                                            <option value="KELUAR" <?php echo ($g_jenis_transaksi == 'KELUAR') ? 'selected' : ''; ?>>Barang Keluar</option>
                                        </select>
                                    </div></div>
                                    <div class="form-group"><label class="col-sm-4 control-label">Nama Barang</label><div class="col-sm-8"><input type="text" name="g_barang" value="<?php echo htmlspecialchars($g_barang); ?>" class="form-control" placeholder="Cari Nama Barang..." /></div></div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Sumber / Tujuan</label>
                                <div class="col-sm-10">
                                    <input type="text" name="g_pihak" value="<?php echo htmlspecialchars($g_pihak); ?>" class="form-control" placeholder="Cari nama Supplier atau Unit..." />
                                </div>
                            </div>
                            <div class="form-group">
                                <div class="col-sm-12">
                                    <button type="submit" class="btn bg-maroon"><i class="fa fa-search"></i> Terapkan Filter</button>
                                    <a href="<?php echo htmlspecialchars($link_back); ?>" class="btn btn-info"><i class="fa fa-refresh"></i> Reset Filter</a>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="box box-primary">
                    <div class="box-header with-border">
                        <h3 class="box-title">Laporan Mutasi Stok Terpadu</h3>
                         <div class="box-tools pull-right">
                             <div class="btn-group">
                                <a href="<?php echo $link_back; ?>&act=export_csv&<?php echo $export_query_string; ?>" class="btn btn-sm btn-default" title="Download sebagai CSV" onclick="return confirm('Anda yakin ingin mengunduh laporan ini sebagai file CSV?');">
                                   <i class="fa fa-file-text-o"></i> CSV
                                </a>
                                <a href="<?php echo $link_back; ?>&act=export_excel&<?php echo $export_query_string; ?>" class="btn btn-sm btn-success" title="Download sebagai Excel" onclick="return confirm('Anda yakin ingin mengunduh laporan ini sebagai file Excel?');">
                                   <i class="fa fa-file-excel-o"></i> Excel
                                </a>
                                <a href="<?php echo $link_back; ?>&act=export_pdf&<?php echo $export_query_string; ?>" class="btn btn-sm btn-danger" title="Cetak atau Simpan sebagai PDF" target="_blank" onclick="return confirm('Ini akan membuka tab baru untuk mencetak laporan sebagai PDF. Lanjutkan?');">
                                   <i class="fa fa-file-pdf-o"></i> PDF
                                </a>
                             </div>
                        </div>
                    </div>
                    <div class="box-body">
                        <div class="row">
                            <div class="col-lg-4 col-xs-6"><div class="small-box bg-green"><div class="inner"><h3><?php echo number_format($total_masuk, 2, ',', '.'); ?></h3><p>Total Kuantitas Masuk</p></div><div class="icon"><i class="ion ion-arrow-down-a"></i></div></div></div>
                            <div class="col-lg-4 col-xs-6"><div class="small-box bg-red"><div class="inner"><h3><?php echo number_format($total_keluar, 2, ',', '.'); ?></h3><p>Total Kuantitas Keluar</p></div><div class="icon"><i class="ion ion-arrow-up-a"></i></div></div></div>
                            <div class="col-lg-4 col-xs-6"><div class="small-box bg-aqua"><div class="inner"><h3><?php echo number_format($stok_net, 2, ',', '.'); ?></h3><p>Perubahan Stok (Net)</p></div><div class="icon"><i class="ion ion-stats-bars"></i></div></div></div>
                        </div>

                        <div class="table-responsive">
                            <table class="table table-bordered table-hover">
                                <thead>
                                    <tr>
                                        <th width="40">No</th>
                                        <th width="150">Tgl Transaksi</th>
                                        <th width="100">Jenis</th>
                                        <th>No. Referensi</th>
                                        <th>Nama Barang</th>
                                        <th>Sumber</th>
                                        <th>Tujuan</th>
                                        <th class="text-right">Jumlah</th>
                                        <th class="text-right">Harga Beli</th>
                                        <th class="text-right">Total Nilai</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php echo $td_table; ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <?php
        break;
}
?>