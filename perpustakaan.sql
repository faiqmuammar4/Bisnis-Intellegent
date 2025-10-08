SELECT * FROM anggota;

INSERT INTO anggota (id_anggota, nm_anggota, alamat, ttl_anggota, status_anggota) VALUES 
(1, 'Faiq Muammar', 'Jl. Braga No.10', 'Bandung, 21 Agustus 2003','Aktif'),
(2, 'M Bintang Hikmattulloh', 'Jl. Merdeka No.22','Jakarta, 22 Mei 2001', 'Aktif'),
(3, 'Novia Ramadhani', 'Jl. Asia Afrika No.5','Bogor, 10 Juli 2003', 'Aktif'),
(4, 'Tegar Dzaki Hakim', 'Jl. Soekarno Hatta No.12','Surabaya, 30 Agustus 2003','Aktif'),
(5, 'Habibirrohim', 'Jl. Pahlawan No.7', 'Yogyakarta, 15 Februari 2002', 'Aktif'),
(6, 'Attar Makhtar', 'Jl. Dipatiukur No.9', 'Bandung, 9 Mei 2004', 'Aktif'),
(7, 'Zikri Alhaq', 'Jl. Gatot Subroto No.11', 'Medan, 1 Januari 2003', 'Aktif'),
(8, 'Fadli Kurnia', 'Jl. Cihampelas No.33', 'Bekasi, 22 November 2002', 'Aktif'),
(9, 'Vinsa Q', 'Jl. Setiabudi No.45', 'Depok, 12 Maret 2004', 'Aktif'),
(10, 'Ibrahim Rassiddy', 'Jl. Antapani No.17', 'Cirebon, 28 April 2003', 'Aktif');


SELECT * FROM buku;


INSERT INTO buku (kd_buku, judul_buku, pengarang, penerbit, jenis_buku) VALUES
(101, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 'Novel'),
(204, 'Negeri 5 Menara', 'Ahmad Fuadi', 'Gramedia Pustaka Utama', 'Novel'),
(315, 'Bumi', 'Tere Liye', 'Gramedia Pustaka Utama', 'Fiksi Remaja'),
(427, 'Sang Pemimpi', 'Andrea Hirata', 'Bentang Pustaka', 'Novel Inspiratif'),
(533, 'Hujan', 'Tere Liye', 'Gramedia Pustaka Utama', 'Fiksi'),
(642, 'Koala Kumal', 'Raditya Dika', 'Bukune', 'Humor'),
(758, 'Dilan 1990', 'Pidi Baiq', 'Pastel Books', 'Romansa Remaja'),
(869, 'Orang-orang Biasa', 'Andrea Hirata', 'Bentang Pustaka', 'Fiksi Sosial'),
(972, 'Rindu', 'Tere Liye', 'Republika', 'Fiksi Religi'),
(108, 'Pulang', 'Leila S. Chudori', 'Kepustakaan Populer Gramedia', 'Novel Sejarah');

SELECT * FROM meminjam;

DROP TABLE meminjam;

DELETE FROM meminjam;

CREATE TABLE meminjam (
    id_pinjam INT (3) PRIMARY KEY,
    tanggal_pinjam DATE,
    jumlah_pinjam INT (2),
    tgl_kembali DATE,
    id_anggota INT (3),
    kd_buku INT (5),

    constraint fk_anggota foreign key (id_anggota) references anggota (id_anggota),
    constraint fk_buku foreign key (kd_buku) references buku (kd_buku)
);

INSERT INTO meminjam (id_pinjam, tanggal_pinjam, jumlah_pinjam, tgl_kembali, id_anggota, kd_buku) VALUES
(1, '2025-10-01', 1, '2025-10-05', 1, 101),
(2, '2025-10-02', 1, '2025-10-06', 2, 204),
(3, '2025-10-03', 2, '2025-10-08', 3, 315),
(4, '2025-10-04', 1, '2025-10-07', 4, 427),
(5, '2025-10-05', 1, '2025-10-09', 5, 533),
(6, '2025-10-06', 1, '2025-10-10', 6, 642),
(7, '2025-10-07', 1, '2025-10-11', 1, 758),
(8, '2025-10-08', 1, '2025-10-12', 3, 869),
(9, '2025-10-09', 2, '2025-10-13', 2, 972),
(10, '2025-10-10', 1, '2025-10-14', 5, 108);


# Nomer 2. Menampilkan yang pernah meminjam buku #

SELECT anggota.id_anggota, anggota.nm_anggota, meminjam.id_pinjam, meminjam.tanggal_pinjam, meminjam.jumlah_pinjam
FROM anggota
JOIN meminjam ON anggota.id_anggota = meminjam.id_anggota;


# Nomer 3. Menampilkan yang tidak pernah meminjam buku #

SELECT anggota.id_anggota, anggota.nm_anggota, meminjam.id_pinjam, meminjam.tanggal_pinjam
FROM anggota
LEFT JOIN meminjam ON anggota.id_anggota = meminjam.id_anggota
WHERE meminjam.id_anggota IS NULL; 

# Nomer 4. Menampilkan anggota yang meminjam buku hari ini #
SELECT * FROM meminjam 
WHERE tanggal_pinjam = '2025-10-8';


# Nomer 5. Menampilkan data yang pernah meminjam buku lebih dari 3 kali #
SELECT * FROM meminjam
WHERE jumlah_pinjam > 3;

UPDATE meminjam
SET jumlah_pinjam = 5
WHERE id_pinjam = 2;


# Nomer 6. Menampilkan data buku yang belum kembali setelah deadline tanggal kembali #
SELECT buku.kd_buku, buku.judul_buku, buku.pengarang, buku.penerbit, buku.jenis_buku, meminjam.tanggal_pinjam, meminjam.tgl_kembali, anggota.nm_anggota
FROM buku
JOIN meminjam ON buku.kd_buku = meminjam.kd_buku
JOIN anggota ON meminjam.id_anggota = anggota.id_anggota
WHERE meminjam.tgl_kembali < CURDATE();


# Nomer 7. Mengubah status keanggotaan menjadi tidak aktif#
UPDATE anggota SET status_anggota = 'Tidak Aktif' 
WHERE id_anggota not in (SELECT DISTINCT id_anggota FROM meminjam); 

SELECT * FROM anggota;