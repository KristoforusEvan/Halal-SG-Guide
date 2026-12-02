<?php
require 'fungsi.php';
require 'koneksi.php';

$user_id = wajibLogin();

$cekUser = mysqli_prepare($conn, 'SELECT id FROM users WHERE id = ?');
mysqli_stmt_bind_param($cekUser, 'i', $user_id);
mysqli_stmt_execute($cekUser);
if (mysqli_num_rows(mysqli_stmt_get_result($cekUser)) !== 1) {
    $_SESSION = array();
    session_destroy();
    gagal('Sesi akun tidak ditemukan. Silakan login kembali.', 401);
}

if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $tempat_id = (isset($_GET['tempat_id']) && is_string($_GET['tempat_id'])) ? trim($_GET['tempat_id']) : '';
    if (!ctype_digit($tempat_id)) {
        gagal('ID tempat tidak valid.');
    }

    $idTempat = (int) $tempat_id;
    $sql = 'SELECT u.id, u.user_id, u.rating, u.komentar,
                   DATE_FORMAT(u.dibuat_pada, "%d %b %Y %H:%i") AS tanggal,
                   usr.username, usr.nama
            FROM ulasan_tempat u
            JOIN users usr ON u.user_id = usr.id
            WHERE u.tempat_id = ?
            ORDER BY u.id DESC';

    $stmt = mysqli_prepare($conn, $sql);
    mysqli_stmt_bind_param($stmt, 'i', $idTempat);
    mysqli_stmt_execute($stmt);
    $res = mysqli_stmt_get_result($stmt);

    $data = array();
    $totalRating = 0;
    $isAdmin = (isset($_SESSION['role']) && $_SESSION['role'] === 'admin');

    while ($row = mysqli_fetch_assoc($res)) {
        $ratingAngka = (int) $row['rating'];
        $totalRating += $ratingAngka;

        $data[] = array(
            'id'            => (int) $row['id'],
            'nama_pengulas' => !empty($row['nama']) ? $row['nama'] : $row['username'],
            'rating'        => $ratingAngka,
            'komentar'      => $row['komentar'],
            'tanggal'       => $row['tanggal'],
            'bisa_hapus'    => ((int) $row['user_id'] === $user_id || $isAdmin)
        );
    }

    $jumlah = count($data);
    $rataRata = $jumlah > 0 ? round($totalRating / $jumlah, 1) : 0;

    berhasil('', array(
        'jumlah'    => $jumlah,
        'rata_rata' => $rataRata,
        'data'      => $data
    ));
}

wajibPost();
$aksi = ambilPost('aksi');

if ($aksi === 'hapus') {
    $id = ambilPost('id');
    if (!ctype_digit($id)) {
        gagal('ID ulasan tidak valid.');
    }

    $idUlasan = (int) $id;
    $isAdmin = (isset($_SESSION['role']) && $_SESSION['role'] === 'admin');

    if ($isAdmin) {
        $stmt = mysqli_prepare($conn, 'DELETE FROM ulasan_tempat WHERE id = ?');
        mysqli_stmt_bind_param($stmt, 'i', $idUlasan);
    } else {
        $stmt = mysqli_prepare($conn, 'DELETE FROM ulasan_tempat WHERE id = ? AND user_id = ?');
        mysqli_stmt_bind_param($stmt, 'ii', $idUlasan, $user_id);
    }

    mysqli_stmt_execute($stmt);
    if (mysqli_stmt_affected_rows($stmt) !== 1) {
        gagal('Ulasan tidak ditemukan atau Anda tidak berhak menghapusnya.', 404);
    }
    berhasil('Ulasan berhasil dihapus.');
}

if ($aksi === 'tambah') {
    $tempat_id = ambilPost('tempat_id');
    $rating    = ambilPost('rating');
    $komentar  = ambilPost('komentar');

    if (!ctype_digit($tempat_id)) {
        gagal('ID tempat tidak valid.');
    }
    if (!ctype_digit($rating) || (int) $rating < 1 || (int) $rating > 5) {
        gagal('Rating wajib dipilih antara 1 sampai 5 bintang.');
    }
    if ($komentar === '') {
        gagal('Komentar ulasan wajib diisi.');
    }
    if (panjangTeks($komentar) > 500) {
        gagal('Komentar ulasan maksimal 500 karakter.');
    }

    $idTempat = (int) $tempat_id;
    $nilaiRating = (int) $rating;

    $cek = mysqli_prepare($conn, 'SELECT id FROM tempat WHERE id = ?');
    mysqli_stmt_bind_param($cek, 'i', $idTempat);
    mysqli_stmt_execute($cek);
    if (mysqli_num_rows(mysqli_stmt_get_result($cek)) !== 1) {
        gagal('Tempat tidak ditemukan.', 404);
    }

    $cekDuplikat = mysqli_prepare($conn, 'SELECT id FROM ulasan_tempat WHERE tempat_id = ? AND user_id = ?');
    mysqli_stmt_bind_param($cekDuplikat, 'ii', $idTempat, $user_id);
    mysqli_stmt_execute($cekDuplikat);
    if (mysqli_num_rows(mysqli_stmt_get_result($cekDuplikat)) > 0) {
        gagal('Anda sudah memberikan ulasan untuk tempat ini. Hapus ulasan sebelumnya jika ingin menulis ulang.');
    }

    try {
        $ins = mysqli_prepare($conn, 'INSERT INTO ulasan_tempat (tempat_id, user_id, rating, komentar) VALUES (?, ?, ?, ?)');
        mysqli_stmt_bind_param($ins, 'iiis', $idTempat, $user_id, $nilaiRating, $komentar);
        mysqli_stmt_execute($ins);
    } catch (mysqli_sql_exception $e) {
        if ($e->getCode() === 1062) {
            gagal('Anda sudah memberikan ulasan untuk tempat ini.');
        }
        throw $e;
    }

    berhasil('Terima kasih! Ulasan Anda berhasil ditambahkan.');
}

gagal('Aksi tidak dikenal.');