-- tabel siswa
CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(50) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);

-- tabel nilai
CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT REFERENCES siswa(id),
    mata_pelajaran VARCHAR(50),
    nilai INT
);

-- DATA SISWA
INSERT INTO siswa (nama, umur, jurusan)
VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Bayu', 16, 'IPA'),
('Rani', 17, 'Bahasa'),
('Mutiara', 16, 'IPS');

-- DATA NILAI SISWA
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai)
VALUES
(1, 'Fisika', 88),
(1, 'Kimia', 92),
(2, 'Ekonomi', 85),
(2, 'Sosiologi', 90),
(3, 'Biologi', 91),
(3, 'Matematika', 87),
(4, 'Bahasa Indonesia', 89),
(4, 'Sastra', 95),
(5, 'Geografi', 80),
(5, 'Sejarah', 84);

-- TABEL DATA
SELECT * FROM nilai;
SELECT * FROM siswa;

-- TAMPILAN JURUSAN IPA
SELECT nama, umur, jurusan
FROM siswa
WHERE jurusan = 'IPA';

-- RATA RATA NILAI
SELECT siswa.nama, AVG(nilai.nilai) AS rata_nilai
FROM siswa
JOIN nilai ON siswa.id = nilai.siswa_id
GROUP BY siswa.nama;

-- RATA RATA DETAIL LENGKAP
SELECT
    siswa.nama,
    siswa.jurusan,
    COUNT(nilai.id) AS jumlah_mapel,
    ROUND(AVG(nilai.nilai), 2) AS rata_nilai
FROM siswa
JOIN nilai ON siswa.id = nilai.siswa_id
GROUP BY siswa.nama, siswa.jurusan
ORDER BY rata_nilai DESC;

-- UPDATE DATA SISWA
UPDATE siswa
SET jurusan = 'IPS'
WHERE nama = 'Andi';

-- HASIL UPDATE ANDI
SELECT * FROM siswa WHERE nama = 'Andi';

-- HAPUS NILAI
DELETE FROM nilai
WHERE siswa_id = 1 AND mata_pelajaran = 'Fisika';

-- HASIL UPDATE NILAI
SELECT * FROM nilai WHERE siswa_id = 1;