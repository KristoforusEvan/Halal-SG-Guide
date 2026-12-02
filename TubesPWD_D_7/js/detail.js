var timerSlide = null;
var timerFade = null;

function buatCarouselGambar(wadah, daftarFoto, namaTempat) {
    kosongkan(wadah);
    if (timerSlide) {
        clearInterval(timerSlide);
        timerSlide = null;
    }
    if (timerFade) {
        clearTimeout(timerFade);
        timerFade = null;
    }

    var daftar = (Array.isArray(daftarFoto) && daftarFoto.length > 0) ? daftarFoto : ['bg-singapore.jpg'];
    var indeksAktif = 0;

    var wrap = buatElemen('div', '', 'carousel-wrap');

    var img = document.createElement('img');
    img.setAttribute('src', 'img/' + daftar[0]);
    img.setAttribute('alt', namaTempat);
    img.className = 'carousel-img';
    img.onerror = function () {
        this.onerror = null;
        this.setAttribute('src', 'img/bg-singapore.jpg');
    };
    wrap.appendChild(img);

    if (daftar.length <= 1) {
        wadah.appendChild(wrap);
        return;
    }

    var counter = buatElemen('span', '1 / ' + daftar.length, 'carousel-counter');
    wrap.appendChild(counter);

    var btnPrev = buatElemen('button', '\u2039', 'carousel-btn carousel-prev');
    btnPrev.setAttribute('type', 'button');
    btnPrev.setAttribute('title', 'Gambar sebelumnya');

    var btnNext = buatElemen('button', '\u203A', 'carousel-btn carousel-next');
    btnNext.setAttribute('type', 'button');
    btnNext.setAttribute('title', 'Gambar berikutnya');

    wrap.appendChild(btnPrev);
    wrap.appendChild(btnNext);

    var dotsWrap = buatElemen('div', '', 'carousel-dots');
    var daftarDot = [];

    for (var i = 0; i < daftar.length; i++) {
        (function (idx) {
            var dot = buatElemen('button', '', idx === 0 ? 'carousel-dot aktif' : 'carousel-dot');
            dot.setAttribute('type', 'button');
            dot.setAttribute('title', 'Gambar ' + (idx + 1));
            dot.addEventListener('click', function () {
                pindahSlide(idx);
                mulaiAutoSlide();
            });
            dotsWrap.appendChild(dot);
            daftarDot.push(dot);
        })(i);
    }
    wrap.appendChild(dotsWrap);

    function pindahSlide(tujuan) {
        indeksAktif = (tujuan + daftar.length) % daftar.length;
        if (timerFade) {
            clearTimeout(timerFade);
            timerFade = null;
        }
        img.classList.add('fading');
        timerFade = setTimeout(function () {
            img.setAttribute('src', 'img/' + daftar[indeksAktif]);
            img.setAttribute('alt', namaTempat + ' (' + (indeksAktif + 1) + ')');
            img.classList.remove('fading');
            timerFade = null;
        }, 140);

        counter.textContent = (indeksAktif + 1) + ' / ' + daftar.length;
        for (var j = 0; j < daftarDot.length; j++) {
            if (j === indeksAktif) {
                daftarDot[j].classList.add('aktif');
            } else {
                daftarDot[j].classList.remove('aktif');
            }
        }
    }

    function mulaiAutoSlide() {
        if (timerSlide) {
            clearInterval(timerSlide);
        }
        timerSlide = setInterval(function () {
            pindahSlide(indeksAktif + 1);
        }, 3500);
    }

    function hentikanAutoSlide() {
        if (timerSlide) {
            clearInterval(timerSlide);
            timerSlide = null;
        }
    }

    btnPrev.addEventListener('click', function () {
        pindahSlide(indeksAktif - 1);
        mulaiAutoSlide();
    });

    btnNext.addEventListener('click', function () {
        pindahSlide(indeksAktif + 1);
        mulaiAutoSlide();
    });

    wrap.addEventListener('mouseenter', hentikanAutoSlide);
    wrap.addEventListener('mouseleave', mulaiAutoSlide);

    wadah.appendChild(wrap);
    mulaiAutoSlide();
}

function tampilPesanUlasan(teks, tipe) {
    var wadah = document.getElementById('pesanUlasan');
    if (!wadah) {
        return;
    }
    kosongkan(wadah);
    if (!teks) {
        return;
    }
    wadah.appendChild(buatElemen('p', teks, tipe));
}

function buatTeksBintang(jumlah) {
    var hasil = '';
    for (var i = 1; i <= 5; i++) {
        hasil += (i <= jumlah) ? '\u2605' : '\u2606';
    }
    return hasil;
}

async function muatUlasan(tempatId) {
    var hasil = await panggilApi('api/ulasan.php?tempat_id=' + encodeURIComponent(tempatId));
    if (sesiHabis(hasil)) {
        return;
    }
    if (!hasil.sukses) {
        tampilPesanUlasan(hasil.pesan, 'error');
        return;
    }

    var ringkasan = document.getElementById('ringkasanRating');
    if (hasil.jumlah > 0) {
        ringkasan.textContent = hasil.rata_rata + ' / 5.0 dari ' + hasil.jumlah + ' ulasan';
    } else {
        ringkasan.textContent = 'Belum ada ulasan';
    }

    var wadah = document.getElementById('daftarUlasan');
    kosongkan(wadah);

    if (hasil.data.length === 0) {
        wadah.appendChild(buatElemen('p', 'Belum ada ulasan untuk tempat ini. Jadilah yang pertama memberikan ulasan!', 'ulasan-kosong'));
        return;
    }

    for (var i = 0; i < hasil.data.length; i++) {
        (function (item) {
            var kartu = buatElemen('div', '', 'ulasan-item');

            var header = buatElemen('div', '', 'ulasan-header');
            var infoKiri = buatElemen('div', '');
            infoKiri.appendChild(buatElemen('strong', item.nama_pengulas));
            infoKiri.appendChild(document.createTextNode(' '));
            infoKiri.appendChild(buatElemen('span', buatTeksBintang(item.rating), 'ulasan-bintang'));
            header.appendChild(infoKiri);

            var infoKanan = buatElemen('div', '', 'ulasan-meta');
            infoKanan.appendChild(buatElemen('span', item.tanggal, 'ulasan-tanggal'));

            if (item.bisa_hapus) {
                infoKanan.appendChild(document.createTextNode(' '));
                var btnHapus = buatElemen('button', 'Hapus', 'tombol-teks aksi-hapus');
                btnHapus.setAttribute('type', 'button');
                btnHapus.addEventListener('click', function () {
                    hapusUlasan(item.id, tempatId);
                });
                infoKanan.appendChild(btnHapus);
            }

            header.appendChild(infoKanan);
            kartu.appendChild(header);
            kartu.appendChild(buatElemen('p', item.komentar, 'ulasan-teks'));

            wadah.appendChild(kartu);
        })(hasil.data[i]);
    }
}

async function hapusUlasan(ulasanId, tempatId) {
    if (!window.confirm('Yakin ingin menghapus ulasan ini?')) {
        return;
    }
    var hasil = await panggilApi('api/ulasan.php', { aksi: 'hapus', id: ulasanId });
    if (sesiHabis(hasil)) {
        return;
    }
    tampilPesanUlasan(hasil.pesan, hasil.sukses ? 'sukses' : 'error');
    if (hasil.sukses) {
        await muatUlasan(tempatId);
    }
}

document.addEventListener('DOMContentLoaded', async function () {
    var sesi = await siapkanHalaman('privat');
    if (!sesi) {
        return;
    }

    var params = new URLSearchParams(window.location.search);
    var id = params.get('id');
    if (!id) {
        tampilPesan('ID tempat tidak ditemukan di URL.', 'error');
        return;
    }

    var hasil = await panggilApi('api/tempat.php?id=' + encodeURIComponent(id));
    if (sesiHabis(hasil)) {
        return;
    }
    if (!hasil.sukses) {
        tampilPesan(hasil.pesan, 'error');
        return;
    }

    var t = hasil.data;
    document.title = t.nama + ' - Halal SG Guide';

    buatCarouselGambar(document.getElementById('detailBanner'), t.galeri, t.nama);

    document.getElementById('detailStatus').textContent = t.status;
    document.getElementById('detailNama').textContent = t.nama;
    document.getElementById('detailArea').textContent = t.area;
    document.getElementById('detailHarga').textContent = t.harga_estimasi;
    document.getElementById('detailAlamat').textContent = t.alamat;
    document.getElementById('detailJam').textContent = t.jam_buka;
    document.getElementById('detailDeskripsi').textContent = t.deskripsi;

    var tombolCatat = document.getElementById('tombolCatat');
    if (t.kategori === 'kuliner') {
        tombolCatat.setAttribute('href', 'makanan.xhtml?nama=' + encodeURIComponent(t.nama));
        tombolCatat.textContent = '+ Catat ke Rencana Kuliner';
    } else if (t.kategori === 'masjid') {
        tombolCatat.setAttribute('href', 'masjid.xhtml?nama=' + encodeURIComponent(t.nama));
        tombolCatat.textContent = '+ Jadwalkan ke Kunjungan Masjid';
    } else {
        tombolCatat.classList.add('sembunyi');
    }

    document.getElementById('kartuDetail').classList.remove('sembunyi');
    document.getElementById('bagianUlasan').classList.remove('sembunyi');

    var inputKomentar = document.getElementById('komentar');
    var inputRating = document.getElementById('rating');
    inputKomentar.addEventListener('input', function () {
        tampilPesanUlasan('', '');
    });
    inputRating.addEventListener('change', function () {
        tampilPesanUlasan('', '');
    });

    document.getElementById('formUlasan').addEventListener('submit', async function (e) {
        e.preventDefault();

        var komentar = inputKomentar.value.trim();
        var rating = inputRating.value;

        if (komentar === '') {
            tampilPesanUlasan('Komentar ulasan wajib diisi.', 'error');
            return;
        }
        if (komentar.length > 500) {
            tampilPesanUlasan('Komentar ulasan maksimal 500 karakter.', 'error');
            return;
        }

        var tombolKirim = this.querySelector('input[type="submit"]');
        if (tombolKirim) {
            tombolKirim.disabled = true;
        }

        var hasilKirim = await panggilApi('api/ulasan.php', {
            aksi: 'tambah',
            tempat_id: id,
            rating: rating,
            komentar: komentar
        });

        if (tombolKirim) {
            tombolKirim.disabled = false;
        }

        if (sesiHabis(hasilKirim)) {
            return;
        }

        tampilPesanUlasan(hasilKirim.pesan, hasilKirim.sukses ? 'sukses' : 'error');
        if (hasilKirim.sukses) {
            document.getElementById('formUlasan').reset();
            await muatUlasan(id);
        }
    });

    await muatUlasan(id);
});