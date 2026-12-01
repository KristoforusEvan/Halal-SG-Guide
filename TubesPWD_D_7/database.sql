DROP DATABASE IF EXISTS db_wisata_halal_sg;
CREATE DATABASE db_wisata_halal_sg;
USE db_wisata_halal_sg;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nama VARCHAR(100) NULL,
    asal_kota VARCHAR(100) NULL,
    foto_profil VARCHAR(100) NULL,
    role ENUM('admin', 'user') NOT NULL DEFAULT 'user'
);

INSERT INTO users (username, email, password, nama, asal_kota, role) VALUES
('admin_halalsg', 'admin@halalsg.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator Halal SG', 'Singapura', 'admin');

CREATE TABLE tempat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    kategori ENUM('wisata', 'kuliner', 'masjid') NOT NULL,
    area VARCHAR(100) NOT NULL,
    harga_estimasi VARCHAR(50) NOT NULL DEFAULT 'Gratis',
    lat DECIMAL(10, 7) NULL,
    lng DECIMAL(10, 7) NULL,
    keterangan VARCHAR(150) NOT NULL,
    deskripsi TEXT NOT NULL,
    alamat VARCHAR(200) NOT NULL,
    jam_buka VARCHAR(100) NOT NULL,
    status VARCHAR(60) NOT NULL,
    foto VARCHAR(100) NOT NULL DEFAULT 'bg-singapore.jpg'
);

-- Data awal katalog lengkap dengan koordinat geografis Singapura
INSERT INTO tempat (nama, kategori, area, harga_estimasi, lat, lng, keterangan, deskripsi, alamat, jam_buka, status, foto) VALUES
('Zam Zam Restaurant', 'kuliner', 'Kampong Glam / Bugis', 'SGD 8 - 18', 1.3025000, 103.8588000, 'Murtabak Rusa & Nasi Briyani', 'Restoran legendaris di kawasan Kampong Glam yang berdiri sejak 1908 dan terkenal dengan hidangan Murtabak, Nasi Briyani, serta Teh Tarik khas India-Muslim.', '697-699 North Bridge Rd, Singapore 198675', 'Setiap hari, 07.00 - 23.00 SGT', 'Sertifikat Halal MUIS', 'zam-zam.jpg'),
('Hajah Maimunah', 'kuliner', 'Kampong Glam / Jalan Pisang', 'SGD 10 - 20', 1.3029000, 103.8576000, 'Nasi Padang & Tahu Telur', 'Rumah makan Nasi Padang dan masakan Melayu tradisional peraih penghargaan Michelin Bib Gourmand dengan puluhan pilihan lauk autentik.', '11 & 15 Jalan Pisang, Singapore 199078', 'Senin - Sabtu, 07.00 - 20.00 SGT', 'Sertifikat Halal MUIS', 'hajah-maimunah.jpg'),
('Encik Tan', 'kuliner', 'Orchard / Bugis', 'SGD 5 - 10', 1.2994000, 103.8554000, 'Laksa & Hainanese Chicken Rice', 'Jaringan kuliner lokal Singapura yang menyajikan hidangan klasik Tionghoa-Singapura versi bersertifikat halal MUIS.', '200 Victoria Street, #B1-K11 Bugis Junction', 'Setiap hari, 10.00 - 22.00 SGT', 'Sertifikat Halal MUIS', 'encik-tan.jpg'),
('Masjid Sultan', 'masjid', 'Kampong Glam / Bugis', 'Gratis', 1.3023000, 103.8589000, 'Ruang sholat luas, tempat wudhu nyaman', 'Masjid ikonik berkubah emas sekaligus monumen nasional di jantung Kampong Glam dengan aula sholat utama berkapasitas besar.', '3 Muscat Street, Singapore 198833', 'Setiap hari, 05.00 - 22.00 SGT', 'Masjid', 'masjid-sultan.jpg'),
('Masjid Al-Falah', 'masjid', 'Orchard Road', 'Gratis', 1.3037000, 103.8358000, 'Akses strategis di pusat belanja Orchard', 'Masjid modern yang terletak tepat di kawasan perbelanjaan Orchard Road (Bideford Road) untuk kemudahan sholat wisatawan.', '22 Bideford Road, #01-01 Cairnhill Place', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid-alfalah.jpg'),
('Masjid Jamae (Chulia)', 'masjid', 'Chinatown', 'Gratis', 1.2834000, 103.8453000, 'Masjid bersejarah di tengah Chinatown', 'Salah satu masjid tertua di Singapura (dibangun tahun 1826) dengan arsitektur eklektik unik di tengah kawasan Chinatown.', '218 South Bridge Road, Singapore 058767', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid-jamae.jpg'),
('Merlion Park & Marina Bay', 'wisata', 'Marina Bay', 'Gratis', 1.2868000, 103.8545000, 'Ikon utama wisata Singapura ramah Muslim', 'Kawasan ikonik tepi teluk dengan patung Merlion dan panorama Marina Bay Sands yang ramah wisatawan Muslim.', '1 Fullerton Rd, Singapore 049213', '24 Jam', 'Destinasi Wisata', 'bg-singapore.jpg'),
('The Dim Sum Place', 'kuliner', 'Kampong Glam / Bugis', 'SGD 15 - 30', 1.3032000, 103.8594000, 'Dim Sum Halal & Bebek Peking', 'Restoran dim sum bersertifikat halal MUIS di kawasan Kampong Glam yang menyajikan beragam pilihan dim sum kukus, goreng, serta bebek panggang khas Kanton.', '791 North Bridge Rd, Singapore 198759', 'Setiap hari, 11.00 - 23.00 SGT', 'Sertifikat Halal MUIS', 'bg-singapore.jpg'),
('Ayam Penyet President', 'kuliner', 'Orchard Road', 'SGD 8 - 15', 1.3044000, 103.8339000, 'Ayam Penyet & Masakan Khas Nusantara', 'Restoran populer di pusat perbelanjaan Orchard Road yang menyajikan hidangan autentik Indonesia bersertifikat halal MUIS seperti ayam penyet, gurame bakar, dan gado-gado.', '304 Orchard Rd, #03-36 Lucky Plaza, Singapore 238863', 'Setiap hari, 10.30 - 21.30 SGT', 'Sertifikat Halal MUIS', 'bg-singapore.jpg'),
('Lau Pa Sat (Satay Street)', 'kuliner', 'Marina Bay / Downtown', 'SGD 10 - 25', 1.2806000, 103.8504000, 'Sate Halal & Kuliner Malam Ikonik', 'Pusat kuliner bersejarah di jantung distrik finansial Singapura yang terkenal dengan deretan gerai sate bersertifikat halal di area terbuka setiap malam hari.', '18 Raffles Quay, Singapore 048582', 'Setiap hari, 24 Jam (Satay Street mulai 19.00 SGT)', 'Tersedia Gerai Halal MUIS', 'bg-singapore.jpg'),
('Masjid Abdul Gafoor', 'masjid', 'Little India / Rochor', 'Gratis', 1.3050000, 103.8539000, 'Masjid bersejarah berarsitektur unik di Little India', 'Monumen nasional Singapura yang dibangun pada tahun 1907 dengan perpaduan arsitektur Saracenic dan Neoklasik serta kaligrafi Arab pada bagian fasadnya.', '41 Dunlop St, Singapore 209369', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'bg-singapore.jpg'),
('Masjid Hajjah Fatimah', 'masjid', 'Beach Road / Bugis', 'Gratis', 1.3033000, 103.8639000, 'Masjid bersejarah dengan menara miring ikonik', 'Masjid warisan budaya yang dibangun pada tahun 1846 dengan ciri khas menara utama bergaya Eropa yang sedikit miring serta ruang sholat yang sejuk dan tenang.', '4001 Beach Rd, Singapore 199584', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'bg-singapore.jpg'),
('Gardens by the Bay', 'wisata', 'Marina Bay / Bayfront', 'Gratis - SGD 32', 1.2816000, 103.8636000, 'Taman futuristik Supertree Grove ramah keluarga', 'Taman ikonik tepi laut dengan instalasi Supertree Grove yang dapat diakses gratis, pertunjukan cahaya malam Garden Rhapsody, serta konservatori Flower Dome dan Cloud Forest.', '18 Marina Gardens Dr, Singapore 018953', 'Setiap hari, 05.00 - 02.00 SGT', 'Destinasi Wisata', 'bg-singapore.jpg'),
('Haji Lane & Arab Street', 'wisata', 'Kampong Glam / Bugis', 'Gratis', 1.3009000, 103.8590000, 'Kawasan mural estetik & pusat kafe halal', 'Lorong ikonik di kawasan Kampong Glam yang dipenuhi seni mural warna-warni, butik independen, serta deretan kafe dan restoran halal di sekitar Masjid Sultan.', 'Haji Lane, Kampong Glam, Singapore 189214', 'Setiap hari, 10.00 - 22.00 SGT', 'Destinasi Wisata', 'bg-singapore.jpg'),
('Jewel Changi Airport', 'wisata', 'Changi Airport', 'Gratis', 1.3602000, 103.9898000, 'Air terjun indoor Rain Vortex & tersedia ruang sholat', 'Kompleks wisata terpadu di Bandara Changi dengan air terjun indoor tertinggi di dunia (HSBC Rain Vortex), puluhan restoran bersertifikat halal MUIS, dan fasilitas musholla.', '78 Airport Blvd, Singapore 819666', 'Setiap hari, 24 Jam (Rain Vortex 10.00 - 22.00 SGT)', 'Destinasi Wisata', 'bg-singapore.jpg');

-- 3. CRUD Itinerary Kuliner (Pribadi milik User)
CREATE TABLE rencana_makanan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    nama_tempat VARCHAR(100) NOT NULL,
    status_halal VARCHAR(50) NOT NULL,
    catatan VARCHAR(255) NOT NULL,
    CONSTRAINT fk_makanan_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 4. CRUD Itinerary Masjid (Pribadi milik User)
CREATE TABLE jadwal_masjid (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    nama_masjid VARCHAR(100) NOT NULL,
    area_singapura VARCHAR(100) NOT NULL,
    waktu_sholat VARCHAR(50) NOT NULL,
    keterangan VARCHAR(255) NOT NULL,
    CONSTRAINT fk_masjid_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 5. Fitur Ulasan & Rating Tempat oleh Pengguna
CREATE TABLE ulasan_tempat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tempat_id INT NOT NULL,
    user_id INT NOT NULL,
    rating TINYINT NOT NULL,
    komentar VARCHAR(500) NOT NULL,
    dibuat_pada DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ulasan_tempat FOREIGN KEY (tempat_id) REFERENCES tempat(id) ON DELETE CASCADE,
    CONSTRAINT fk_ulasan_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE tempat_galeri (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tempat_id INT NOT NULL,
    foto VARCHAR(100) NOT NULL,
    CONSTRAINT fk_galeri_tempat FOREIGN KEY (tempat_id) REFERENCES tempat(id) ON DELETE CASCADE
);