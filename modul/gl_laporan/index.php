<?php
// Mencegah akses langsung ke file jika dipanggil via URI
if (preg_match("/\bindex.php\b/i", $_SERVER['REQUEST_URI'])) {
    exit;
}

// ================================================================= //
// BAGIAN 1: FUNGSI UTAMA UNTUK MENGAMBIL DATA LAPORAN (REFACTORING) //
// Fungsi ini akan dipanggil oleh semua 'case' di bawah.
// ================================================================= //

/**
 * Mengambil data laporan mutasi stok dari database berdasarkan filter.
 *
 * @param mysqli $db_connection Koneksi database mysqli.
 * @param array $filters Berisi semua parameter filter (tgl_awal, tgl_akhir, dll).
 * @return mysqli_result|false Hasil query atau false jika gagal.
 */
function getLaporanMutasiData($db_connection, $filters)
{
    $sql = "SELECT * FROM gl_laporan WHERE 1=1";
    $conditions = [];
    $params = [];
    $types = '';

    // Filter Tanggal
    if (!empty($filters['tgl_awal'])) {
        $conditions[] = "tgl_transaksi >= ?";
        $params[] = $filters['tgl_awal'] . " 00:00:00";
        $types .= 's';
    }
    if (!empty($filters['tgl_akhir'])) {
        $conditions[] = "tgl_transaksi <= ?";
        $params[] = $filters['tgl_akhir'] . " 23:59:59";
        $types .= 's';
    }

    // Filter Jenis Transaksi
    if (!empty($filters['jenis_transaksi'])) {
        $conditions[] = "jenis_transaksi = ?";
        $params[] = $filters['jenis_transaksi'];
        $types .= 's';
    }

    // !! FITUR BARU: Filter Jenis Barang
    if (!empty($filters['jenis_barang'])) {
        $conditions[] = "jenis_barang = ?";
        $params[] = $filters['jenis_barang'];
        $types .= 's';
    }

    // Filter Nama Barang
    if (!empty($filters['barang'])) {
        $conditions[] = "nama_barang LIKE ?";
        $params[] = "%" . $filters['barang'] . "%";
        $types .= 's';
    }

    // Filter Pihak (Sumber/Tujuan)
    if (!empty($filters['pihak'])) {
        $conditions[] = "(sumber LIKE ? OR tujuan LIKE ?)";
        $params[] = "%" . $filters['pihak'] . "%";
        $params[] = "%" . $filters['pihak'] . "%";
        $types .= 'ss';
    }

    if (count($conditions) > 0) {
        $sql .= " AND " . implode(" AND ", $conditions);
    }
    $sql .= " ORDER BY tgl_transaksi DESC, id_laporan DESC";

    $stmt = mysqli_prepare($db_connection, $sql);
    if (!empty($types) && count($params) > 0) {
        mysqli_stmt_bind_param($stmt, $types, ...$params);
    }
    mysqli_stmt_execute($stmt);
    return mysqli_stmt_get_result($stmt);
}


// ================================================================= //
// BAGIAN 2: PENGUMPULAN PARAMETER FILTER DARI URL (METHOD GET)      //
// ================================================================= //

$act = isset($_GET['act']) ? $_GET['act'] : 'default';

$filters = [
    'tgl_awal'      => isset($_GET['g_tgl_awal']) && !empty($_GET['g_tgl_awal']) ? $_GET['g_tgl_awal'] : date('Y-m-01'),
    'tgl_akhir'     => isset($_GET['g_tgl_akhir']) && !empty($_GET['g_tgl_akhir']) ? $_GET['g_tgl_akhir'] : date('Y-m-t'),
    'jenis_transaksi' => isset($_GET['g_jenis_transaksi']) ? $_GET['g_jenis_transaksi'] : '',
    'jenis_barang'  => isset($_GET['g_jenis_barang']) ? $_GET['g_jenis_barang'] : '', // !! Parameter Baru
    'barang'        => isset($_GET['g_barang']) ? trim($_GET['g_barang']) : '',
    'pihak'         => isset($_GET['g_pihak']) ? trim($_GET['g_pihak']) : ''
];

// Buat string query parameter untuk digunakan di link export
$export_query_string = http_build_query([
    'g_tgl_awal' => $filters['tgl_awal'],
    'g_tgl_akhir' => $filters['tgl_akhir'],
    'g_jenis_transaksi' => $filters['jenis_transaksi'],
    'g_jenis_barang' => $filters['jenis_barang'],
    'g_barang' => $filters['barang'],
    'g_pihak' => $filters['pihak']
]);

// Untuk mengisi dropdown Jenis Barang, kita ambil dari database
// Asumsi: Anda punya tabel `gl_jenis_barang` atau mengambil distinct dari `gl_laporan`
$jenis_barang_options = '';
$sql_jenis = "SELECT DISTINCT jenis_barang FROM gl_laporan WHERE jenis_barang IS NOT NULL AND jenis_barang != '' ORDER BY jenis_barang ASC";
$res_jenis = mysqli_query($db_result, $sql_jenis);
while ($row_jenis = mysqli_fetch_assoc($res_jenis)) {
    $selected = ($filters['jenis_barang'] == $row_jenis['jenis_barang']) ? 'selected' : '';
    $jenis_barang_options .= '<option value="' . htmlspecialchars($row_jenis['jenis_barang']) . '" ' . $selected . '>' . htmlspecialchars($row_jenis['jenis_barang']) . '</option>';
}


// ================================================================= //
// BAGIAN 3: LOGIKA UTAMA BERDASARKAN AKSI (act)                     //
// ================================================================= //

switch ($act) {
    case 'export_csv':
    case 'export_excel':
        // Panggil fungsi untuk ambil data
        $result = getLaporanMutasiData($db_result, $filters);

        $filename = "Laporan_Mutasi_Stok_" . date('Y-m-d') . ($act == 'export_csv' ? '.csv' : '.xls');
        $content_type = ($act == 'export_csv' ? 'text/csv' : 'application/vnd.ms-excel');

        header('Content-Type: ' . $content_type);
        header('Content-Disposition: attachment; filename="' . $filename . '"');

        $output = fopen('php://output', 'w');
        // Tulis header kolom (tambah 'Satuan')
        fputcsv($output, [
            'Tgl Transaksi',
            'Jenis Transaksi',
            'Jenis Barang',
            'No. Referensi',
            'Nama Barang',
            'Sumber',
            'Tujuan',
            'Jumlah',
            'Satuan',
            'Harga Beli',
            'Total Nilai'
        ]);

        // Tulis data baris
        while ($row = mysqli_fetch_assoc($result)) {
            fputcsv($output, [
                date('Y-m-d H:i', strtotime($row['tgl_transaksi'])),
                $row['jenis_transaksi'],
                $row['jenis_barang'],
                $row['no_referensi'],
                $row['nama_barang'],
                $row['sumber'],
                $row['tujuan'],
                number_format($row['jumlah'], 2, '.', ''),
                $row['satuan'], // !! Kolom Baru
                number_format($row['harga'], 2, '.', ''),
                number_format($row['total_nilai'], 2, '.', '')
            ]);
        }
        fclose($output);
        exit;

    case 'export_pdf':
        // Panggil fungsi untuk ambil data
        $result = getLaporanMutasiData($db_result, $filters);
?>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Cetak Laporan Mutasi Stok</title>
            <style>
                body {
                    font-family: Arial, sans-serif;
                    font-size: 10px;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                }

                th,
                td {
                    border: 1px solid #ddd;
                    padding: 6px;
                    text-align: left;
                }

                th {
                    background-color: #f2f2f2;
                }

                .text-right {
                    text-align: right;
                }

                h2,
                p {
                    margin: 0 0 10px 0;
                }
            </style>
        </head>

        <body onload="window.print()">
            <h2>Laporan Mutasi Stok</h2>
            <p>
                <strong>Periode:</strong> <?php echo date('d/m/Y', strtotime($filters['tgl_awal'])); ?> - <?php echo date('d/m/Y', strtotime($filters['tgl_akhir'])); ?> <br>
                <strong>Dicetak pada:</strong> <?php echo date('d/m/Y H:i'); ?>
            </p>
            <hr>
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Tgl Transaksi</th>
                        <th>Jenis</th>
                        <th>No. Ref</th>
                        <th>Nama Barang</th>
                        <th>Jenis Barang</th>
                        <th>Sumber</th>
                        <th>Tujuan</th>
                        <th class="text-right">Jumlah</th>
                        <th>Satuan</th>
                        <th class="text-right">Harga</th>
                        <th class="text-right">Total</th>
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
                                <td>' . htmlspecialchars($row['jenis_barang']) . '</td>
                                <td>' . htmlspecialchars($row['sumber']) . '</td>
                                <td>' . htmlspecialchars($row['tujuan']) . '</td>
                                <td class="text-right">' . number_format($row['jumlah'], 2) . '</td>
                                <td>' . htmlspecialchars($row['satuan']) . '</td>
                                <td class="text-right">' . ($row['jenis_transaksi'] == 'MASUK' ? number_format($row['harga'], 2) : '0.00') . '</td>
                                <td class="text-right">' . ($row['jenis_transaksi'] == 'MASUK' ? number_format($row['total_nilai'], 2) : '0.00') . '</td>
                            </tr>';
                        }
                    } else {
                        echo "<tr><td colspan='12' style='text-align:center;'>Tidak ada data ditemukan.</td></tr>";
                    }
                    ?>
                </tbody>
            </table>
        </body>

        </html>
    <?php
        exit;

    default:
        // Panggil fungsi untuk ambil data
        $result = getLaporanMutasiData($db_result, $filters);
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
                    $harga_display = '-';
                    $total_display = '-';
                }

                $td_table .= '<tr>
                    <td>' . $no . '</td>
                    <td>' . date('d-m-Y H:i', strtotime($row['tgl_transaksi'])) . '</td>
                    <td>' . $label_jenis . '</td>
                    <td>' . htmlspecialchars($row['no_referensi']) . '</td>
                    <td>' . htmlspecialchars($row['nama_barang']) . '</td>
                    <td>' . htmlspecialchars($row['jenis_barang']) . '</td>
                    <td>' . htmlspecialchars($row['sumber']) . '</td>
                    <td>' . htmlspecialchars($row['tujuan']) . '</td>
                    <td class="text-right">' . number_format($row['jumlah'], 2, ',', '.') . '</td>
                    <td>' . htmlspecialchars($row['satuan']) . '</td>
                    <td class="text-right">' . $harga_display . '</td>
                    <td class="text-right">' . $total_display . '</td>
                </tr>';
            }
        } else {
            $td_table .= "<tr><td colspan='12' class='text-center'>Tidak ada data mutasi stok yang ditemukan sesuai filter.</td></tr>";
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
                                    <div class="form-group"><label class="col-sm-4 control-label">Tanggal Mulai</label>
                                        <div class="col-sm-8"><input type="date" name="g_tgl_awal" value="<?php echo htmlspecialchars($filters['tgl_awal']); ?>" class="form-control" /></div>
                                    </div>
                                    <div class="form-group"><label class="col-sm-4 control-label">Tanggal Selesai</label>
                                        <div class="col-sm-8"><input type="date" name="g_tgl_akhir" value="<?php echo htmlspecialchars($filters['tgl_akhir']); ?>" class="form-control" /></div>
                                    </div>
                                    <div class="form-group"><label class="col-sm-4 control-label">Jenis Transaksi</label>
                                        <div class="col-sm-8">
                                            <select name="g_jenis_transaksi" class="form-control">
                                                <option value="" <?php echo ($filters['jenis_transaksi'] == '') ? 'selected' : ''; ?>>-- Semua Jenis --</option>
                                                <option value="MASUK" <?php echo ($filters['jenis_transaksi'] == 'MASUK') ? 'selected' : ''; ?>>Barang Masuk</option>
                                                <option value="KELUAR" <?php echo ($filters['jenis_transaksi'] == 'KELUAR') ? 'selected' : ''; ?>>Barang Keluar</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group"><label class="col-sm-4 control-label">Jenis Barang</label>
                                        <div class="col-sm-8">
                                            <select name="g_jenis_barang" class="form-control">
                                                <option value="">-- Semua Jenis Barang --</option>
                                                <?php echo $jenis_barang_options; ?>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="form-group"><label class="col-sm-4 control-label">Nama Barang</label>
                                        <div class="col-sm-8"><input type="text" name="g_barang" value="<?php echo htmlspecialchars($filters['barang']); ?>" class="form-control" placeholder="Cari Nama Barang..." /></div>
                                    </div>
                                    <div class="form-group"><label class="col-sm-4 control-label">Sumber/Tujuan</label>
                                        <div class="col-sm-8"><input type="text" name="g_pihak" value="<?php echo htmlspecialchars($filters['pihak']); ?>" class="form-control" placeholder="Cari Supplier atau Unit..." /></div>
                                    </div>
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
                                <a href="<?php echo $link_back; ?>&act=export_csv&<?php echo $export_query_string; ?>" class="btn btn-sm btn-default" title="Download sebagai CSV"><i class="fa fa-file-text-o"></i> CSV</a>
                                <a href="<?php echo $link_back; ?>&act=export_excel&<?php echo $export_query_string; ?>" class="btn btn-sm btn-success" title="Download sebagai Excel"><i class="fa fa-file-excel-o"></i> Excel</a>
                                <a href="<?php echo $link_back; ?>&act=export_pdf&<?php echo $export_query_string; ?>" class="btn btn-sm btn-danger" title="Cetak atau Simpan sebagai PDF" target="_blank"><i class="fa fa-file-pdf-o"></i> PDF</a>
                            </div>
                        </div>
                    </div>
                    <div class="box-body">
                        <div class="row">
                            <div class="col-lg-4 col-xs-6">
                                <div class="small-box bg-green">
                                    <div class="inner">
                                        <h3><?php echo number_format($total_masuk, 2, ',', '.'); ?></h3>
                                        <p>Total Kuantitas Masuk</p>
                                    </div>
                                    <div class="icon"><i class="ion ion-arrow-down-a"></i></div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-xs-6">
                                <div class="small-box bg-red">
                                    <div class="inner">
                                        <h3><?php echo number_format($total_keluar, 2, ',', '.'); ?></h3>
                                        <p>Total Kuantitas Keluar</p>
                                    </div>
                                    <div class="icon"><i class="ion ion-arrow-up-a"></i></div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-xs-6">
                                <div class="small-box bg-aqua">
                                    <div class="inner">
                                        <h3><?php echo number_format($stok_net, 2, ',', '.'); ?></h3>
                                        <p>Perubahan Stok (Net)</p>
                                    </div>
                                    <div class="icon"><i class="ion ion-stats-bars"></i></div>
                                </div>
                            </div>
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
                                        <th>Jenis Barang</th>
                                        <th>Sumber</th>
                                        <th>Tujuan</th>
                                        <th class="text-right">Jumlah</th>
                                        <th>Satuan</th>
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