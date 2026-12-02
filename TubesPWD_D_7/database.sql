-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 06:15 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

DROP DATABASE IF EXISTS `db_wisata_halal_sg`;
CREATE DATABASE `db_wisata_halal_sg` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_wisata_halal_sg`;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_wisata_halal_sg`
--

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_masjid`
--

CREATE TABLE `jadwal_masjid` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `nama_masjid` varchar(100) NOT NULL,
  `area_singapura` varchar(100) NOT NULL,
  `waktu_sholat` varchar(50) NOT NULL,
  `keterangan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rencana_makanan`
--

CREATE TABLE `rencana_makanan` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `nama_tempat` varchar(100) NOT NULL,
  `status_halal` varchar(50) NOT NULL,
  `catatan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tempat`
--

CREATE TABLE `tempat` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kategori` enum('wisata','kuliner','masjid') NOT NULL,
  `area` varchar(100) NOT NULL,
  `harga_estimasi` varchar(50) NOT NULL DEFAULT 'Gratis',
  `lat` decimal(10,7) DEFAULT NULL,
  `lng` decimal(10,7) DEFAULT NULL,
  `keterangan` varchar(150) NOT NULL,
  `deskripsi` text NOT NULL,
  `alamat` varchar(200) NOT NULL,
  `jam_buka` varchar(100) NOT NULL,
  `status` varchar(60) NOT NULL,
  `foto` varchar(100) NOT NULL DEFAULT 'bg-singapore.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tempat`
--

INSERT INTO `tempat` (`id`, `nama`, `kategori`, `area`, `harga_estimasi`, `lat`, `lng`, `keterangan`, `deskripsi`, `alamat`, `jam_buka`, `status`, `foto`) VALUES
(1, 'Zam Zam Restaurant', 'kuliner', 'Kampong Glam / Bugis', 'SGD 8 - 18', 1.3025000, 103.8588000, 'Murtabak Rusa & Nasi Briyani', 'Restoran legendaris di kawasan Kampong Glam yang berdiri sejak 1908 dan terkenal dengan hidangan Murtabak, Nasi Briyani, serta Teh Tarik khas India-Muslim.', '697-699 North Bridge Rd, Singapore 198675', 'Setiap hari, 07.00 - 23.00 SGT', 'Sertifikat Halal MUIS', 'zam-zam.jpg'),
(2, 'Hajah Maimunah', 'kuliner', 'Kampong Glam / Jalan Pisang', 'SGD 10 - 20', 1.3029000, 103.8576000, 'Nasi Padang & Tahu Telur', 'Rumah makan Nasi Padang dan masakan Melayu tradisional peraih penghargaan Michelin Bib Gourmand dengan puluhan pilihan lauk autentik.', '11 & 15 Jalan Pisang, Singapore 199078', 'Senin - Sabtu, 07.00 - 20.00 SGT', 'Sertifikat Halal MUIS', 'hajah-maimunah.jpg'),
(3, 'Encik Tan', 'kuliner', 'Orchard / Bugis', 'SGD 5 - 10', 1.2994000, 103.8554000, 'Laksa & Hainanese Chicken Rice', 'Jaringan kuliner lokal Singapura yang menyajikan hidangan klasik Tionghoa-Singapura versi bersertifikat halal MUIS.', '200 Victoria Street, #B1-K11 Bugis Junction', 'Setiap hari, 10.00 - 22.00 SGT', 'Sertifikat Halal MUIS', 'encik-tan.jpg'),
(4, 'Masjid Sultan', 'masjid', 'Kampong Glam / Bugis', 'Gratis', 1.3023000, 103.8589000, 'Ruang sholat luas, tempat wudhu nyaman', 'Masjid ikonik berkubah emas sekaligus monumen nasional di jantung Kampong Glam dengan aula sholat utama berkapasitas besar.', '3 Muscat Street, Singapore 198833', 'Setiap hari, 05.00 - 22.00 SGT', 'Masjid', 'masjid-sultan.jpg'),
(5, 'Masjid Al-Falah', 'masjid', 'Orchard Road', 'Gratis', 1.3037000, 103.8358000, 'Akses strategis di pusat belanja Orchard', 'Masjid modern yang terletak tepat di kawasan perbelanjaan Orchard Road (Bideford Road) untuk kemudahan sholat wisatawan.', '22 Bideford Road, #01-01 Cairnhill Place', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid-alfalah.jpg'),
(6, 'Masjid Jamae (Chulia)', 'masjid', 'Chinatown', 'Gratis', 1.2834000, 103.8453000, 'Masjid bersejarah di tengah Chinatown', 'Salah satu masjid tertua di Singapura (dibangun tahun 1826) dengan arsitektur eklektik unik di tengah kawasan Chinatown.', '218 South Bridge Road, Singapore 058767', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid-jamae.jpg'),
(7, 'Merlion Park & Marina Bay', 'wisata', 'Marina Bay', 'Gratis', 1.2868000, 103.8545000, 'Ikon utama wisata Singapura ramah Muslim', 'Kawasan ikonik tepi teluk dengan patung Merlion dan panorama Marina Bay Sands yang ramah wisatawan Muslim.', '1 Fullerton Rd, Singapore 049213', '24 Jam', 'Destinasi Wisata', 'bg-singapore.jpg'),
(8, 'The Dim Sum Place', 'kuliner', 'Kampong Glam / Bugis', 'SGD 15 - 30', 1.3032000, 103.8594000, 'Dim Sum Halal & Bebek Peking', 'Restoran dim sum bersertifikat halal MUIS di kawasan Kampong Glam yang menyajikan beragam pilihan dim sum kukus, goreng, serta bebek panggang khas Kanton.', '791 North Bridge Rd, Singapore 198759', 'Setiap hari, 11.00 - 23.00 SGT', 'Sertifikat Halal MUIS', 'dimsums.jpg'),
(9, 'Ayam Penyet President', 'kuliner', 'Orchard Road', 'SGD 8 - 15', 1.3044000, 103.8339000, 'Ayam Penyet & Masakan Khas Nusantara', 'Restoran populer di pusat perbelanjaan Orchard Road yang menyajikan hidangan autentik Indonesia bersertifikat halal MUIS seperti ayam penyet, gurame bakar, dan gado-gado.', '304 Orchard Rd, #03-36 Lucky Plaza, Singapore 238863', 'Setiap hari, 10.30 - 21.30 SGT', 'Sertifikat Halal MUIS', 'PXL_20220323_042243545.JPG'),
(10, 'Lau Pa Sat (Satay Street)', 'kuliner', 'Marina Bay / Downtown', 'SGD 10 - 25', 1.2806000, 103.8504000, 'Sate Halal & Kuliner Malam Ikonik', 'Pusat kuliner bersejarah di jantung distrik finansial Singapura yang terkenal dengan deretan gerai sate bersertifikat halal di area terbuka setiap malam hari.', '18 Raffles Quay, Singapore 048582', 'Setiap hari, 24 Jam (Satay Street mulai 19.00 SGT)', 'Tersedia Gerai Halal MUIS', 'lau-pa-sat-singapore-1.webp'),
(11, 'Masjid Abdul Gafoor', 'masjid', 'Little India / Rochor', 'Gratis', 1.3050000, 103.8539000, 'Masjid bersejarah berarsitektur unik di Little India', 'Monumen nasional Singapura yang dibangun pada tahun 1907 dengan perpaduan arsitektur Saracenic dan Neoklasik serta kaligrafi Arab pada bagian fasadnya.', '41 Dunlop St, Singapore 209369', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid-abdul.jpg'),
(12, 'Masjid Hajjah Fatimah', 'masjid', 'Beach Road / Bugis', 'Gratis', 1.3033000, 103.8639000, 'Masjid bersejarah dengan menara miring ikonik', 'Masjid warisan budaya yang dibangun pada tahun 1846 dengan ciri khas menara utama bergaya Eropa yang sedikit miring serta ruang sholat yang sejuk dan tenang.', '4001 Beach Rd, Singapore 199584', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid_fatimah.jpg'),
(13, 'Gardens by the Bay', 'wisata', 'Marina Bay / Bayfront', 'Gratis - SGD 32', 1.2816000, 103.8636000, 'Taman futuristik Supertree Grove ramah keluarga', 'Taman ikonik tepi laut dengan instalasi Supertree Grove yang dapat diakses gratis, pertunjukan cahaya malam Garden Rhapsody, serta konservatori Flower Dome dan Cloud Forest.', '18 Marina Gardens Dr, Singapore 018953', 'Setiap hari, 05.00 - 02.00 SGT', 'Destinasi Wisata', 'garden.jpg'),
(14, 'Haji Lane & Arab Street', 'wisata', 'Kampong Glam / Bugis', 'Gratis', 1.3009000, 103.8590000, 'Kawasan mural estetik & pusat kafe halal', 'Lorong ikonik di kawasan Kampong Glam yang dipenuhi seni mural warna-warni, butik independen, serta deretan kafe dan restoran halal di sekitar Masjid Sultan.', 'Haji Lane, Kampong Glam, Singapore 189214', 'Setiap hari, 10.00 - 22.00 SGT', 'Destinasi Wisata', 'arab-street-food-singapore.webp'),
(15, 'Jewel Changi Airport', 'wisata', 'Changi Airport', 'Gratis', 1.3602000, 103.9898000, 'Air terjun indoor Rain Vortex & tersedia ruang sholat', 'Kompleks wisata terpadu di Bandara Changi dengan air terjun indoor tertinggi di dunia (HSBC Rain Vortex), puluhan restoran bersertifikat halal MUIS, dan fasilitas musholla.', '78 Airport Blvd, Singapore 819666', 'Setiap hari, 24 Jam (Rain Vortex 10.00 - 22.00 SGT)', 'Destinasi Wisata', 'tempat_1796187757_407.jpg'),
(16, 'Warong Nasi Pariaman', 'kuliner', 'Kampong Glam / Bugis', 'SGD 7 - 15', 1.3016000, 103.8596000, 'Nasi Padang tertua di Singapura sejak 1948', 'Kedai Nasi Padang legendaris milik keluarga Muslim di kawasan Kampong Glam yang terkenal dengan rendang sapi, ayam bakar, sambal goreng, dan sayur lodeh autentik.', '738 North Bridge Rd, Singapore 198706', 'Setiap hari, 07.30 - 15.00 SGT', 'Muslim-Owned (Pemilik Muslim)', 'warung nasi.webp'),
(17, 'Segar Restaurant', 'kuliner', 'Chinatown', 'SGD 10 - 22', 1.2852000, 103.8449000, 'Hidangan Zi Char & Seafood Halal di Chinatown', 'Restoran Chinese-Muslim bersertifikat halal MUIS di Chinatown Point yang menyajikan masakan khas Zi Char seperti salted egg chicken, ikan kukus, dan udang sereal.', '133 New Bridge Rd, #B2-39 Chinatown Point, Singapore 059413', 'Setiap hari, 11.30 - 21.30 SGT', 'Sertifikat Halal MUIS', 'restoran segar.jpg'),
(18, 'Tongue Tip Lanzhou Beef Noodles', 'kuliner', 'Chinatown / Bugis', 'SGD 10 - 18', 1.2853000, 103.8448000, 'Mie tarik daging sapi khas Muslim Lanzhou', 'Restoran mie tarik buatan tangan bersertifikat halal MUIS dengan kaldu daging sapi kaya rempah, irisan daging sapi empuk, dan minyak cabai khas Tiongkok Barat Laut.', '133 New Bridge Rd, #01-43 Chinatown Point, Singapore 059413', 'Setiap hari, 11.00 - 21.30 SGT', 'Sertifikat Halal MUIS', 'lanzhou.jpg'),
(19, 'Padi @ Bussorah', 'kuliner', 'Kampong Glam / Bugis', 'SGD 12 - 25', 1.3014000, 103.8592000, 'Nasi Ambeng & Hidangan Melayu Dekat Masjid Sultan', 'Restoran bersertifikat halal MUIS di jalur pedestrian Bussorah Street dengan pemandangan langsung ke Masjid Sultan, terkenal dengan sajian Nasi Ambeng dan tahu telur.', '53 Bussorah St, Singapore 199469', 'Setiap hari, 11.00 - 22.00 SGT', 'Sertifikat Halal MUIS', 'bussorah.jpg'),
(20, 'Masjid Omar Kampong Melaka', 'masjid', 'Clarke Quay / Chinatown', 'Gratis', 1.2892000, 103.8442000, 'Situs masjid tertua di Singapura (sejak 1820)', 'Masjid bersejarah di tepi Singapore River yang pertama kali didirikan pada tahun 1820 oleh komunitas Muslim asal Palembang dan menjadi titik singgah nyaman dekat Clarke Quay.', '10 Keng Cheow St, Singapore 059607', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid omar.jpg'),
(21, 'Masjid Temenggong Daeng Ibrahim', 'masjid', 'HarbourFront / Telok Blangah', 'Gratis', 1.2709000, 103.8168000, 'Masjid bersejarah dekat HarbourFront & Sentosa', 'Masjid berarsitektur Melayu klasik yang berlokasi dekat kawasan HarbourFront dan VivoCity, sangat strategis bagi wisatawan Muslim sebelum atau sesudah berkunjung ke Pulau Sentosa.', '30 Telok Blangah Rd, Singapore 098827', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid temenggong.jpg'),
(22, 'Masjid Malabar', 'masjid', 'Kampong Glam / Victoria St', 'Gratis', 1.3042000, 103.8602000, 'Masjid ikonik berkubah emas & keramik biru', 'Satu-satunya masjid komunitas Muslim Malabar di Singapura dengan ciri khas fasad keramik biru-putih dan kubah emas di persimpangan Victoria Street dan Jalan Sultan.', '471 Victoria St, Singapore 198370', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid malabar.jpg'),
(23, 'Universal Studios Singapore & Sentosa', 'wisata', 'HarbourFront / Sentosa', 'Gratis - SGD 83', 1.2540000, 103.8238000, 'Taman hiburan ikonik dengan fasilitas musholla', 'Destinasi hiburan utama di Pulau Sentosa yang dilengkapi fasilitas ruang sholat (surau) di dalam area taman bermain serta pilihan restoran bersertifikat halal MUIS.', '8 Sentosa Gateway, Sentosa Island, Singapore 098269', 'Setiap hari, 10.00 - 19.00 SGT', 'Destinasi Wisata', 'universal studio.jpg'),
(24, 'Singapore Botanic Gardens', 'wisata', 'Orchard / Tanglin', 'Gratis', 1.3138000, 103.8159000, 'Taman botani Warisan Dunia UNESCO gratis', 'Kebun raya bersejarah seluas 82 hektare yang menjadi situs Warisan Dunia UNESCO pertama di Singapura, cocok untuk wisata santai keluarga dengan akses MRT langsung.', '1 Cluny Rd, Singapore 259569', 'Setiap hari, 05.00 - 00.00 SGT', 'Destinasi Wisata', 'botanic garden.jpg'),
(25, 'ArtScience Museum & Marina Bay Sands', 'wisata', 'Marina Bay / Bayfront', 'SGD 25 - 40', 1.2863000, 103.8593000, 'Museum berbentuk teratai dengan pameran digital', 'Museum ikonik berbentuk bunga teratai di kawasan Marina Bay Sands yang menampilkan pameran seni digital interaktif serta terhubung dengan mal yang memiliki ruang sholat.', '6 Bayfront Ave, Singapore 018974', 'Setiap hari, 10.00 - 19.00 SGT', 'Destinasi Wisata', 'artscience.jpg'),
(26, 'Islamic Restaurant', 'kuliner', 'Kampong Glam / Bugis', 'SGD 12 - 25', 1.3027000, 103.8591000, 'Nasi Briyani legendaris halal sejak 1921', 'Restoran bersejarah bersertifikat halal MUIS yang berdiri sejak 1921 di kawasan Kampong Glam dan terkenal dengan sajian Nasi Briyani daging kambing dan ayam autentik.', '735 North Bridge Rd, Singapore 198703', 'Setiap hari, 10.00 - 22.00 SGT', 'Sertifikat Halal MUIS', 'islamic-restaurant.jpg'),
(27, 'The Malayan Council', 'kuliner', 'Kampong Glam / Bugis', 'SGD 20 - 40', 1.3016000, 103.8594000, 'Kuliner fusion Melayu-Western halal', 'Restoran milik Muslim populer di Bussorah Street yang memadukan cita rasa Melayu dan Western seperti Smoked Duck Lemak Chili Padi serta kue Ondeh-Ondeh.', '71 Bussorah St, Singapore 199484', 'Setiap hari, 11.00 - 23.00 SGT', 'Muslim-Owned (Pemilik Muslim)', 'malayan-council.jpg'),
(28, 'Tipo Pasta Bar', 'kuliner', 'Kampong Glam / Bugis', 'SGD 15 - 30', 1.3023000, 103.8617000, 'Pasta handmade artisan bersertifikat halal', 'Restoran pasta buatan tangan bersertifikat halal MUIS di kawasan Aliwal Street yang menawarkan pilihan jenis pasta segar dan saus racikan khas.', '28 Aliwal St, #01-07, Singapore 199918', 'Setiap hari, 11.00 - 22.00 SGT', 'Sertifikat Halal MUIS', 'tipo-pasta.jpg'),
(29, 'Masjid Yusof Ishak', 'masjid', 'Woodlands', 'Gratis', 1.4304000, 103.7924000, 'Masjid modern berarsitektur Nusantara di Singapura Utara', 'Masjid megah di kawasan Woodlands yang dinamai dari Presiden pertama Singapura, memadukan arsitektur tradisional Nusantara dengan fasilitas modern ramah keluarga.', '10 Woodlands Drive 17, Singapore 737740', 'Setiap hari, 05.00 - 22.00 SGT', 'Masjid', 'masjid-yusof-ishak.jpg'),
(30, 'Singapore Flyer', 'wisata', 'Marina Bay', 'SGD 40', 1.2893000, 103.8631000, 'Bianglala raksasa dengan panorama Marina Bay', 'Bianglala observasi ikonik setinggi 165 meter di tepi Marina Bay yang menyuguhkan pemandangan 360 derajat kota Singapura serta dilengkapi fasilitas musholla di area terminal.', '30 Raffles Ave, Singapore 039803', 'Setiap hari, 10.00 - 22.00 SGT', 'Destinasi Wisata', 'singapore-flyer.jpg'),
(31, 'National Gallery Singapore', 'wisata', 'City Hall / Civic District', 'Gratis - SGD 20', 1.2902000, 103.8515000, 'Museum seni ikonik dengan ruang sholat & kuliner halal', 'Museum seni modern Asia Tenggara di gedung bersejarah bekas Mahkamah Agung dan Balai Kota Singapura yang dilengkapi fasilitas musholla serta restoran bersertifikat halal.', '1 St Andrews Rd, Singapore 178957', 'Setiap hari, 10.00 - 19.00 SGT', 'Destinasi Wisata', 'national-gallery.jpg'),
(32, 'Tekka Centre', 'kuliner', 'Little India / Rochor', 'SGD 4 - 12', 1.3061000, 103.8507000, 'Sentra kuliner hawker halal India-Muslim & Melayu', 'Pusat kuliner legendaris di gerbang Little India yang memiliki deretan gerai halal terkenal seperti Dum Briyani, Roti Prata, Murtabak, dan Rojak India.', '665 Buffalo Rd, Singapore 210665', 'Setiap hari, 06.30 - 21.00 SGT', 'Tersedia Gerai Halal MUIS', 'tekka-centre.jpg'),
(33, 'Masjid Angullia', 'masjid', 'Little India / Serangoon Rd', 'Gratis', 1.3125000, 103.8548000, 'Masjid bersejarah berfasad terakota di Little India', 'Masjid bersejarah yang didirikan pada tahun 1890 di jantung Serangoon Road dekat Mustafa Centre, menjadi pusat ibadah utama bagi jamaah dan wisatawan di kawasan Little India.', '265 Serangoon Rd, Singapore 218099', 'Setiap hari, 05.00 - 22.00 SGT', 'Masjid', 'masjid-angullia.jpg'),
(34, 'Poulet', 'kuliner', 'Orchard Road', 'SGD 16 - 32', 1.3040000, 103.8318000, 'Restoran hidangan Prancis bersertifikat halal MUIS', 'Restoran kasual modern bersertifikat halal MUIS di ION Orchard yang terkenal dengan sajian ayam panggang khas Prancis (French Roast Chicken) dan saus jamur klasik.', '2 Orchard Turn, #B3-21 ION Orchard, Singapore 238801', 'Setiap hari, 11.30 - 22.00 SGT', 'Sertifikat Halal MUIS', 'poulet-singapore.jpg'),
(35, 'S.E.A. Aquarium', 'wisata', 'HarbourFront / Sentosa', 'SGD 32 - 44', 1.2583000, 103.8205000, 'Akuarium raksasa di Sentosa ramah wisatawan Muslim', 'Salah satu akuarium terbesar di dunia di Resorts World Sentosa dengan lebih dari 100.000 biota laut serta akses mudah ke musholla dan restoran halal di kawasan resor.', '8 Sentosa Gateway, Sentosa Island, Singapore 098269', 'Setiap hari, 10.00 - 19.00 SGT', 'Destinasi Wisata', 'sea-aquarium.jpg'),
(36, 'Geylang Serai Market & Food Centre', 'kuliner', 'Geylang Serai / Paya Lebar', 'SGD 4 - 12', 1.3163000, 103.8982000, 'Pasar tradisional & pusat kuliner halal Melayu terbesar', 'Pusat kebudayaan komunitas Melayu-Muslim Singapura dengan arsitektur atap Minangkabau khas dan puluhan gerai kuliner halal seperti Nasi Ambeng, Mee Rebus, dan Goreng Pisang.', '1 Geylang Serai, Singapore 402001', 'Setiap hari, 06.00 - 22.00 SGT', 'Sentra Kuliner Halal', 'geylang-serai.jpg'),
(37, 'Masjid Khalid', 'masjid', 'Geylang / Joo Chiat', 'Gratis', 1.3142000, 103.8998000, 'Masjid warisan budaya di kawasan Joo Chiat', 'Masjid bersejarah yang berdiri sejak tahun 1917 di kawasan kultural Joo Chiat dan Geylang Serai dengan suasana ibadah yang hangat dan ramah jamaah.', '130 Joo Chiat Rd, Singapore 427416', 'Setiap hari, 05.30 - 21.30 SGT', 'Masjid', 'masjid-khalid.jpg'),
(38, 'Singapore Zoo', 'wisata', 'Mandai / Singapore Utara', 'SGD 38 - 49', 1.4043000, 103.7930000, 'Kebun binatang kelas dunia dengan restoran halal & surau', 'Taman satwa konsep terbuka di kawasan Mandai yang menyediakan fasilitas ruang sholat (surau) di area pintu masuk serta pilihan restoran bersertifikat halal MUIS.', '80 Mandai Lake Rd, Singapore 729826', 'Setiap hari, 08.30 - 18.00 SGT', 'Destinasi Wisata', 'singapore-zoo.jpg'),
(39, 'Zuzu Turkish & Mediterranean Restaurant', 'kuliner', 'Kampong Glam / Bugis', 'SGD 18 - 38', 1.3015000, 103.8593000, 'Kebab & masakan autentik Turki halal di Bussorah St', 'Restoran halal bergaya Turki dan Mediterania di kawasan Kampong Glam yang menyajikan beragam pilihan kebab panggang, mezze, roti pide, dan teh apel khas Turki.', '56 Bussorah St, Singapore 199472', 'Setiap hari, 11.30 - 23.00 SGT', 'Halal', 'zuzu-turkish.jpg'),
(40, 'Asian Civilisations Museum', 'wisata', 'City Hall / Civic District', 'Gratis - SGD 25', 1.2875000, 103.8514000, 'Museum peradaban Asia dengan galeri Seni Islam', 'Museum nasional di tepi Singapore River yang menampilkan koleksi warisan budaya Asia termasuk galeri khusus Seni Islam (Islamic Art) dan dekat dengan fasilitas musholla.', '1 Empress Pl, Singapore 179555', 'Setiap hari, 10.00 - 19.00 SGT', 'Destinasi Wisata', 'asian-civilisations-museum.jpg');
-- --------------------------------------------------------

--
-- Table structure for table `tempat_galeri`
--

CREATE TABLE `tempat_galeri` (
  `id` int(11) NOT NULL,
  `tempat_id` int(11) NOT NULL,
  `foto` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tempat_galeri`
--

INSERT INTO `tempat_galeri` (`id`, `tempat_id`, `foto`) VALUES
(1, 15, 'galeri_15_1796187588_0_56.jpg'),
(2, 15, 'galeri_15_1796187757_0_70.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `ulasan_tempat`
--

CREATE TABLE `ulasan_tempat` (
  `id` int(11) NOT NULL,
  `tempat_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `komentar` varchar(500) NOT NULL,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `asal_kota` varchar(100) DEFAULT NULL,
  `foto_profil` varchar(100) DEFAULT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `nama`, `asal_kota`, `foto_profil`, `role`) VALUES
(1, 'admin_halalsg', 'admin@halalsg.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator Halal SG', 'Singapura', NULL, 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jadwal_masjid`
--
ALTER TABLE `jadwal_masjid`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_masjid_user` (`user_id`);

--
-- Indexes for table `rencana_makanan`
--
ALTER TABLE `rencana_makanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_makanan_user` (`user_id`);

--
-- Indexes for table `tempat`
--
ALTER TABLE `tempat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tempat_galeri`
--
ALTER TABLE `tempat_galeri`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_galeri_tempat` (`tempat_id`);

--
-- Indexes for table `ulasan_tempat`
--
ALTER TABLE `ulasan_tempat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unik_ulasan_user_tempat` (`tempat_id`, `user_id`),
  ADD KEY `fk_ulasan_tempat` (`tempat_id`),
  ADD KEY `fk_ulasan_user` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jadwal_masjid`
--
ALTER TABLE `jadwal_masjid`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rencana_makanan`
--
ALTER TABLE `rencana_makanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tempat`
--
ALTER TABLE `tempat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tempat_galeri`
--
ALTER TABLE `tempat_galeri`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ulasan_tempat`
--
ALTER TABLE `ulasan_tempat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jadwal_masjid`
--
ALTER TABLE `jadwal_masjid`
  ADD CONSTRAINT `fk_masjid_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rencana_makanan`
--
ALTER TABLE `rencana_makanan`
  ADD CONSTRAINT `fk_makanan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tempat_galeri`
--
ALTER TABLE `tempat_galeri`
  ADD CONSTRAINT `fk_galeri_tempat` FOREIGN KEY (`tempat_id`) REFERENCES `tempat` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ulasan_tempat`
--
ALTER TABLE `ulasan_tempat`
  ADD CONSTRAINT `fk_ulasan_tempat` FOREIGN KEY (`tempat_id`) REFERENCES `tempat` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ulasan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;