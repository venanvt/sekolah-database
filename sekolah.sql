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