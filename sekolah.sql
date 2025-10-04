CREATE DATABASE sekolah;
\c sekolah;   

CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);

CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT,
    mata_pelajaran VARCHAR(100),
    nilai INT,
    FOREIGN KEY (siswa_id) REFERENCES siswa(id)
);

INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Kirana', 16, 'IPA'),
('Bayu', 17, 'Bahasa'),
('Baek', 16, 'IPS');

INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(1, 'Bahasa Inggris', 90),
(2, 'Matematika', 78),
(2, 'Bahasa Inggris', 88),
(3, 'Matematika', 92),
(3, 'Bahasa Inggris', 87),
(4, 'Matematika', 80),
(4, 'Bahasa Inggris', 95),
(5, 'Matematika', 85),
(5, 'Bahasa Inggris', 89);


SELECT * FROM siswa;

SELECT nama 
FROM siswa 
WHERE jurusan = 'IPA';

SELECT siswa.nama, AVG(nilai.nilai) AS rata_nilai
FROM siswa
JOIN nilai ON siswa.id = nilai.siswa_id
GROUP BY siswa.nama;

UPDATE siswa
SET jurusan = 'Bahasa'
WHERE nama = 'Budi';

DELETE FROM nilai
WHERE siswa_id = 2 AND mata_pelajaran = 'Matematika';