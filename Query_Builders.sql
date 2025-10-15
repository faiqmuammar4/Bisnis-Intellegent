## Nomer 1 ##
CREATE TABLE nelayan (
    id_nelayan INT PRIMARY KEY AUTO_INCREMENT,
    nama_nelayan VARCHAR(100),
    alamat VARCHAR(255)
);

CREATE TABLE kapal (
    id_kapal INT PRIMARY KEY AUTO_INCREMENT,
    nama_kapal VARCHAR(100),
    kapasitas_kapal DECIMAL(10,2),
    id_nelayan INT,
    FOREIGN KEY (id_nelayan) REFERENCES nelayan(id_nelayan)
);

CREATE TABLE daerah_tangkap (
    id_daerah INT PRIMARY KEY AUTO_INCREMENT,
    nama_daerah VARCHAR(100),
    koordinat VARCHAR(100)
);

CREATE TABLE jenis_ikan (
    id_jenis_ikan INT PRIMARY KEY AUTO_INCREMENT,
    nama_ikan VARCHAR(100),
    kategori_ikan VARCHAR(50)
);

CREATE TABLE hasil_tangkapan (
    id_tangkapan INT PRIMARY KEY AUTO_INCREMENT,
    id_kapal INT,
    id_jenis_ikan INT,
    id_daerah INT,
    berat_tangkapan DECIMAL(10,2),
    FOREIGN KEY (id_kapal) REFERENCES kapal(id_kapal),
    FOREIGN KEY (id_jenis_ikan) REFERENCES jenis_ikan(id_jenis_ikan),
    FOREIGN KEY (id_daerah) REFERENCES daerah_tangkap(id_daerah)
);

CREATE TABLE pelabuhan (
    id_pelabuhan INT PRIMARY KEY AUTO_INCREMENT,
    nama_pelabuhan VARCHAR(100),
    lokasi VARCHAR(255)
);
CREATE TABLE pendaratan_ikan (
    id_pendaratan INT PRIMARY KEY AUTO_INCREMENT,
    id_pelabuhan INT,
    id_tangkapan INT,
    tanggal_pendaratan DATE,
    FOREIGN KEY (id_pelabuhan) REFERENCES pelabuhan(id_pelabuhan),
    FOREIGN KEY (id_tangkapan) REFERENCES hasil_tangkapan(id_tangkapan)
);

CREATE TABLE penjual_ikan (
    id_penjual INT PRIMARY KEY AUTO_INCREMENT,
    nama_penjual VARCHAR(100),
    id_pelabuhan INT,
    FOREIGN KEY (id_pelabuhan) REFERENCES pelabuhan(id_pelabuhan)
);

CREATE TABLE harga_ikan (
    id_harga INT PRIMARY KEY AUTO_INCREMENT,
    id_jenis_ikan INT,
    id_pelabuhan INT,
    harga_per_kg DECIMAL(10,2),
    FOREIGN KEY (id_jenis_ikan) REFERENCES jenis_ikan(id_jenis_ikan),
    FOREIGN KEY (id_pelabuhan) REFERENCES pelabuhan(id_pelabuhan)
);

CREATE TABLE pembeli_ikan (
    id_pembeli INT PRIMARY KEY AUTO_INCREMENT,
    nama_pembeli VARCHAR(100),
    id_penjual INT,
    jumlah_pembelian DECIMAL(10,2),
    tanggal_pembelian DATE,
    FOREIGN KEY (id_penjual) REFERENCES penjual_ikan(id_penjual)
);


## Nomer 2 ##
INSERT INTO nelayan (id_nelayan, nama_nelayan, alamat) VALUES
(1, 'Budi', 'Jalan Laut 10'),
(2, 'Slamet', 'Jalan Samudra 20'),
(3, 'Joko', 'Jalan Bahari 5'),
(4, 'Hasan', 'Jalan Pelabuhan 15'),
(5, 'Hendra', 'Jalan Karang 30'),
(6, 'Rahmat', 'Jalan Laut Selatan 12'),
(7, 'Dewi', 'Jalan Samudra Kecil 18'),
(8, 'Fajar', 'Jalan Ikan Patin 9'),
(9, 'Rizal', 'Jalan Pantai Timur 27'),
(10, 'Andi', 'Jalan Karang Laut 5');

INSERT INTO kapal (id_kapal, nama_kapal, kapasitas_kapal, id_nelayan) VALUES
(101, 'Sumber Laut', 100, 1),
(102, 'Makmur Jaya', 120, 2),
(103, 'Bahari Indah', 150, 3),
(104, 'Laut Sejahtera', 200, 4),
(105, 'Nusantara Indah', 180, 5),
(106, 'Nusantara', 130, 6),
(107, 'Samudra Perkasa', 150, 7),
(108, 'Angin Laut', 110, 8),
(109, 'Bintang Laut', 140, 9),
(110, 'Bahari Sejahtera', 120, 10);

INSERT INTO jenis_ikan (id_jenis_ikan, nama_ikan, kategori_ikan) VALUES
(1, 'Tongkol', 'Pelagis Kecil'),
(2, 'Tenggiri', 'Pelagis Besar'),
(3, 'Cakalang', 'Pelagis Kecil'),
(4, 'Layur', 'Demersal'),
(5, 'Kakap Merah', 'Karang'),
(6, 'Tuna', 'Pelagis Besar'),
(7, 'Barakuda', 'Pelagis Besar'),
(8, 'Ikan Kembung', 'Pelagis Kecil'),
(9, 'Layang', 'Pelagis Kecil'),
(10, 'Kakap', 'Karang');

INSERT INTO daerah_tangkap (id_daerah, nama_daerah, koordinat) VALUES
(301, 'Laut Jawa', '-6.112, 110.419'),
(302, 'Samudra Hindia', '-9.412, 112.873'),
(303, 'Selat Makassar', '-2.205, 117.461'),
(304, 'Laut Banda', '-4.523, 129.289'),
(305, 'Selat Karimata', '-1.832, 108.972'),
(306, 'Laut Sulawesi', '-3.945, 123.721'),
(307, 'Selat Sunda', '-5.882, 105.842'),
(308, 'Laut Jawa', '-6.105, 110.719'),
(309, 'Laut Maluku', '-1.654, 126.451'),
(310, 'Samudra Hindia', '-9.125, 112.453');

INSERT INTO hasil_tangkapan (id_tangkapan, id_kapal, id_jenis_ikan, id_daerah, berat_tangkapan) VALUES
(5001, 101, 1, 301, 500),
(5002, 102, 2, 302, 400),
(5003, 103, 3, 303, 350),
(5004, 104, 4, 304, 450),
(5005, 105, 5, 305, 600),
(5006, 106, 6, 306, 520),
(5007, 107, 7, 307, 480),
(5008, 108, 8, 308, 360),
(5009, 109, 9, 309, 420),
(5010, 110, 10, 310, 530),
(5011, 101, 1, 301, 200),
(5012, 102, 2, 302, 150),
(5013, 103, 3, 303, 300),
(5014, 104, 4, 304, 250),
(5015, 105, 5, 305, 220),
(5016, 106, 6, 306, 180),
(5017, 102, 2, 302, 160),
(5018, 104, 4, 304, 210),
(5019, 106, 6, 306, 190),
(5020, 107, 7, 307, 230),
(5021, 108, 8, 308, 400);

INSERT INTO pelabuhan (id_pelabuhan, nama_pelabuhan, lokasi) VALUES
(1, 'Pelabuhan Perikanan Samudra Jakarta', 'Jakarta'),
(2, 'Pelabuhan Perikanan Samudra Cilacap', 'Cilacap'),
(3, 'Pelabuhan Perikanan Samudra Bitung', 'Bitung'),
(4, 'Pelabuhan Perikanan Samudra Kendari', 'Kendari'),
(5, 'Pelabuhan Perikanan Samudra Ambon', 'Ambon'),
(6, 'Pelabuhan Perikanan Samudra Tual', 'Tual'),
(7, 'Pelabuhan Perikanan Samudra Palabuhanratu', 'Palabuhanratu'),
(8, 'Pelabuhan Perikanan Samudra Muara Angke', 'Jakarta Utara'),
(9, 'Pelabuhan Perikanan Samudra Ternate', 'Ternate'),
(10, 'Pelabuhan Perikanan Samudra Bali', 'Bali');

INSERT INTO pendaratan_ikan (id_pendaratan, id_pelabuhan, id_tangkapan, tanggal_pendaratan) VALUES
(9001, 1, 5001, '2024-09-12'),
(9002, 2, 5002, '2024-09-13'),
(9003, 3, 5003, '2024-09-14'),
(9004, 4, 5004, '2024-09-15'),
(9005, 5, 5005, '2024-09-16'),
(9006, 6, 5006, '2024-09-16'),
(9007, 7, 5007, '2024-09-17'),
(9008, 8, 5008, '2024-09-17'),
(9009, 9, 5009, '2024-09-18'),
(9010, 10, 5010, '2024-09-18'),
(9011, 1, 5011, '2024-09-19'),
(9012, 2, 5012, '2024-09-19'),
(9013, 3, 5013, '2024-09-20'),
(9014, 4, 5014, '2024-09-20'),
(9015, 5, 5015, '2024-09-21'),
(9016, 6, 5016, '2024-09-25'),
(9017, 2, 5017, '2024-09-26'),
(9018, 4, 5018, '2024-09-27'),
(9019, 6, 5019, '2024-09-28'),
(9020, 7, 5020, '2024-09-29'),
(9021, 10, 5021, '2024-09-30');

INSERT INTO penjual_ikan (id_penjual, nama_penjual, id_pelabuhan) VALUES
(101, 'Pak Budi', 1),
(102, 'Pak Slamet', 2),
(103, 'Pak Joko', 3),
(104, 'Bu Siti', 4),
(105, 'Pak Yoyo', 5),
(106, 'Pak Herman', 6),
(107, 'Bu Nina', 7),
(108, 'Pak Edi', 8),
(109, 'Bu Wati', 9),
(110, 'Pak Suryo', 10);

INSERT INTO harga_ikan (id_harga, id_jenis_ikan, id_pelabuhan, harga_per_kg) VALUES
(1, 1, 1, 50000),
(2, 2, 2, 75000),
(3, 3, 3, 60000),
(4, 4, 4, 40000),
(5, 5, 5, 85000),
(6, 6, 6, 85000),
(7, 7, 7, 76000),
(8, 8, 8, 35000),
(9, 9, 9, 32000),
(10, 10, 10, 70000);


INSERT INTO pembeli_ikan (id_pembeli, nama_pembeli, id_penjual, jumlah_pembelian, tanggal_pembelian) VALUES
(1001, 'Pak Ahmad', 101, 50, '2024-09-12'),
(1002, 'Bu Rini', 102, 100, '2024-09-13'),
(1003, 'Pak Sugeng', 103, 75, '2024-09-14'),
(1004, 'Bu Dian', 104, 60, '2024-09-15'),
(1005, 'Pak Iwan', 106, 90, '2024-09-16'),
(1006, 'Bu Ani', 107, 40, '2024-09-16'),
(1007, 'Pak Hari', 108, 120, '2024-09-17'),
(1008, 'Bu Nita', 109, 85, '2024-09-17'),
(1009, 'Pak Danu', 110, 70, '2024-09-18'),
(1010, 'Bu Sari', 101, 95, '2024-09-18'),
(1011, 'Pak Ahmad', 101, 50, '2024-09-19'),
(1012, 'Pak Budi', 102, 75, '2024-09-19'),
(1013, 'Bu Citra', 103, 60, '2024-09-20'),
(1014, 'Bu Dewi', 104, 80, '2024-09-20'),
(1015, 'Pak Eko', 106, 70, '2024-09-21'),
(1016, 'Pak Fahmi', 101, 55, '2024-09-25'),
(1017, 'Bu Gita', 103, 62, '2024-09-26'),
(1018, 'Pak Hendra', 104, 78, '2024-09-27'),
(1019, 'Bu Indah', 102, 8, '2024-09-28'),
(1020, 'Pak Joko', 106, 710, '2024-09-29');


## Nomer 3 ##
UPDATE hasil_tangkapan
SET berat_tangkapan = 550
WHERE id_tangkapan = 5001;


## Nomer 4 ##
UPDATE harga_ikan
SET harga_per_kg = 80000
WHERE id_jenis_ikan = 2 AND id_pelabuhan = 2;


## Nomer 5 ##
UPDATE penjual_ikan
SET nama_penjual = 'Pak Joni'
WHERE nama_penjual = 'Pak Joko';


## Nomer 6 ##
UPDATE pelabuhan
SET lokasi = 'Ambon Baru'
WHERE lokasi = 'Ambon';


## Nomer 7 ##
UPDATE pendaratan_ikan
SET tanggal_pendaratan = '2024-09-15'
WHERE id_pendaratan = 9003;


## Nomer 8 ##
DELETE FROM pendaratan_ikan
WHERE tanggal_pendaratan < '2024-09-30';


## Nomer 9 ##
-- Hapus data yang terkait di tabel pendaratan_ikan terlebih dahulu
DELETE FROM pendaratan_ikan
WHERE id_tangkapan = 5021;

-- Lalu hapus data utama di tabel hasil_tangkapan
DELETE FROM hasil_tangkapan
WHERE id_tangkapan = 5021;


## Nomer 10 ##
DELETE FROM penjual_ikan
WHERE id_penjual NOT IN (
    SELECT DISTINCT id_penjual FROM pembeli_ikan
);


## Nomer 11 ##
SELECT nama_kapal, kapasitas_kapal
FROM kapal
WHERE kapasitas_kapal > 150;


## Nomer 12 ##
SELECT *
FROM jenis_ikan
WHERE kategori_ikan = 'Pelagis Kecil';


## Nomer 13 ##
SELECT 
    n.id_nelayan,
    n.nama_nelayan,
    SUM(h.berat_tangkapan) AS total_tangkapan
FROM hasil_tangkapan h
JOIN kapal k ON h.id_kapal = k.id_kapal
JOIN nelayan n ON k.id_nelayan = n.id_nelayan
GROUP BY n.id_nelayan, n.nama_nelayan;


## Nomer 14 ##
SELECT nama_pembeli, jumlah_pembelian
FROM pembeli_ikan
WHERE jumlah_pembelian > 100;


## Nomer 15 ##
SELECT 
    j.nama_ikan,
    h.harga_per_kg
FROM harga_ikan h
JOIN jenis_ikan j ON h.id_jenis_ikan = j.id_jenis_ikan
WHERE h.harga_per_kg > 60000;


## Nomer 16 ##
SELECT *
FROM pembeli_ikan
WHERE tanggal_pembelian = '2024-09-20';


## Nomer 17 ##
SELECT 
    h.id_tangkapan,
    j.nama_ikan,
    h.berat_tangkapan
FROM hasil_tangkapan h
JOIN jenis_ikan j ON h.id_jenis_ikan = j.id_jenis_ikan;


## Nomer 18 ##
SELECT 
    d.nama_daerah,
    SUM(h.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan h
JOIN daerah_tangkap d ON h.id_daerah = d.id_daerah
GROUP BY d.nama_daerah;


## Nomer 19 ##
SELECT 
    j.nama_ikan,
    AVG(h.harga_per_kg) AS rata_harga
FROM harga_ikan h
JOIN jenis_ikan j ON h.id_jenis_ikan = j.id_jenis_ikan
GROUP BY j.nama_ikan;


## Nomer 20 ##
SELECT 
    n.id_nelayan,
    n.nama_nelayan,
    SUM(h.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan h
JOIN kapal k ON h.id_kapal = k.id_kapal
JOIN nelayan n ON k.id_nelayan = n.id_nelayan
GROUP BY n.id_nelayan, n.nama_nelayan;


## Nomer 21 ##
SELECT 
    p.id_penjual,
    p.nama_penjual,
    COUNT(b.id_pembeli) AS total_jumlah_pembeli
FROM penjual_ikan p
LEFT JOIN pembeli_ikan b ON p.id_penjual = b.id_penjual
GROUP BY p.id_penjual, p.nama_penjual;


## Nomer 22 ##
SELECT 
    j.nama_ikan,
    SUM(h.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan h
JOIN jenis_ikan j ON h.id_jenis_ikan = j.id_jenis_ikan
GROUP BY j.nama_ikan
ORDER BY total_berat_tangkapan DESC
LIMIT 1;


## Nomer 23 ##
SELECT 
    n.id_nelayan,
    n.nama_nelayan,
    j.id_jenis_ikan,
    j.nama_ikan,
    SUM(h.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan h
JOIN kapal k ON h.id_kapal = k.id_kapal
JOIN nelayan n ON k.id_nelayan = n.id_nelayan
JOIN jenis_ikan j ON h.id_jenis_ikan = j.id_jenis_ikan
GROUP BY n.id_nelayan, n.nama_nelayan, j.id_jenis_ikan, j.nama_ikan
ORDER BY n.nama_nelayan, j.nama_ikan;


## Nomer 24 ##
SELECT pelabuhan.id_pelabuhan, pelabuhan.nama_pelabuhan, (
    SELECT AVG(harga_ikan.harga_per_kg)
    FROM harga_ikan
    WHERE harga_ikan.id_pelabuhan = pelabuhan.id_pelabuhan
) AS rata_rata_harga
FROM pelabuhan
ORDER BY nama_pelabuhan ASC;


## Nomer 25 ##
SELECT 
    p.id_pembeli,
    p.nama_pembeli,
    (p.jumlah_pembelian_kg * (
        SELECT h.harga_per_kg 
        FROM harga_ikan h 
        JOIN penjual_ikan pj ON h.id_pelabuhan = pj.id_pelabuhan 
        WHERE pj.id_penjual = p.id_penjual 
        LIMIT 1
    )) AS total_pembelian
FROM pembeli_ikan p
HAVING total_pembelian > 5000
ORDER BY total_pembelian DESC;

