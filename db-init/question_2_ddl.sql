CREATE TABLE KOTA
(
    id_kota   SERIAL PRIMARY KEY,
    nama_kota VARCHAR(100) NOT NULL,
    provinsi  VARCHAR(100) NOT NULL,
    kode_pos  VARCHAR(10)
);

CREATE TABLE SPESIALISASI
(
    id_spesialisasi       SERIAL PRIMARY KEY,
    nama_spesialisasi     VARCHAR(100) NOT NULL,
    kategori_spesialisasi VARCHAR(50)  NOT NULL
);

CREATE TABLE LOKASI
(
    id_lokasi SERIAL PRIMARY KEY,
    alamat    TEXT         NOT NULL,
    kota_rs   VARCHAR(100) NOT NULL,
    kecamatan VARCHAR(100)
);

CREATE TABLE PASIEN
(
    id_pasien     SERIAL PRIMARY KEY,
    nama_pasien   VARCHAR(100) NOT NULL,
    tanggal_lahir DATE         NOT NULL,
    id_kota       INT          NOT NULL,
    no_telepon    VARCHAR(20),
    FOREIGN KEY (id_kota) REFERENCES KOTA (id_kota)
);

CREATE TABLE RUMAHSAKIT
(
    id_rumahsakit   SERIAL PRIMARY KEY,
    nama_rumahsakit VARCHAR(200) NOT NULL,
    id_lokasi       INT          NOT NULL,
    tipe_rumahsakit VARCHAR(20) CHECK (tipe_rumahsakit IN ('Tipe A', 'Tipe B', 'Tipe C', 'Tipe D')),
    FOREIGN KEY (id_lokasi) REFERENCES LOKASI (id_lokasi)
);

CREATE TABLE DOKTER
(
    id_dokter       SERIAL PRIMARY KEY,
    nama_dokter     VARCHAR(100) NOT NULL,
    id_spesialisasi INT          NOT NULL,
    id_rumahsakit   INT          NOT NULL,
    tahun_praktik   INT          NOT NULL,
    FOREIGN KEY (id_spesialisasi) REFERENCES SPESIALISASI (id_spesialisasi),
    FOREIGN KEY (id_rumahsakit) REFERENCES RUMAHSAKIT (id_rumahsakit)
);

CREATE TABLE APPOINTMENT
(
    id_appointment      SERIAL PRIMARY KEY,
    id_pasien           INT  NOT NULL,
    id_dokter           INT  NOT NULL,
    tanggal_appointment DATE NOT NULL,
    waktu_appointment   TIME NOT NULL,
    status_appointment  VARCHAR(20) CHECK (status_appointment IN ('Pending', 'Selesai', 'Dibatalkan')),
    keluhan             TEXT,
    FOREIGN KEY (id_pasien) REFERENCES PASIEN (id_pasien),
    FOREIGN KEY (id_dokter) REFERENCES DOKTER (id_dokter)
);


INSERT INTO KOTA (nama_kota, provinsi, kode_pos)
VALUES ('Surabaya', 'Jawa Timur', '60111'),
       ('Malang', 'Jawa Timur', '65112'),
       ('Jakarta', 'DKI Jakarta', '10110'),
       ('Bandung', 'Jawa Barat', '40111');

INSERT INTO SPESIALISASI (nama_spesialisasi, kategori_spesialisasi)
VALUES ('Kardiologi', 'Penyakit Dalam'),
       ('Bedah Jantung', 'Bedah'),
       ('Bedah Umum', 'Bedah'),
       ('Pediatri', 'Anak'),
       ('Neurologi', 'Penyakit Dalam');

INSERT INTO LOKASI (alamat, kota_rs, kecamatan)
VALUES ('Jl. Raya Darmo 90', 'Surabaya', 'Wonokromo'),
       ('Jl. Ahmad Yani 45', 'Surabaya', 'Gubeng'),
       ('Jl. Diponegoro 100', 'Malang', 'Klojen'),
       ('Jl. Sudirman 200', 'Jakarta', 'Tanah Abang');

INSERT INTO RUMAHSAKIT (nama_rumahsakit, id_lokasi, tipe_rumahsakit)
VALUES ('RS Darmo', 1, 'Tipe A'),
       ('RS Siloam Surabaya', 2, 'Tipe A'),
       ('RS Saiful Anwar', 3, 'Tipe B'),
       ('RS Pondok Indah', 4, 'Tipe A');

INSERT INTO DOKTER (nama_dokter, id_spesialisasi, id_rumahsakit, tahun_praktik)
VALUES ('Dr. Ahmad Kardio, SpJP', 1, 1, 2008),
       ('Dr. Budi Bedah, SpBTKV', 2, 1, 2012),
       ('Dr. Citra Anak, SpA', 4, 3, 2015),
       ('Dr. Doni Bedah, SpB', 3, 2, 2010),
       ('Dr. Eka Neuro, SpN', 5, 4, 2005);

INSERT INTO PASIEN (nama_pasien, tanggal_lahir, id_kota, no_telepon)
VALUES ('Andi Wijaya', '1985-05-15', 1, '081234567890'),
       ('Budi Santoso', '1990-08-20', 2, '082345678901'),
       ('Citra Dewi', '1978-12-10', 1, '083456789012'),
       ('Dina Putri', '2000-03-25', 3, '084567890123');

INSERT INTO APPOINTMENT (id_pasien, id_dokter, tanggal_appointment, waktu_appointment, status_appointment, keluhan)
VALUES (1, 1, '2024-01-15', '10:00:00', 'Selesai', 'Jantung berdebar'),
       (2, 1, '2024-01-20', '14:00:00', 'Selesai', 'Nyeri dada'),
       (3, 2, '2024-03-10', '09:00:00', 'Selesai', 'Jantung koroner'),
       (1, 4, '2024-02-05', '11:00:00', 'Pending', 'Sakit perut'),
       (4, 3, '2024-01-25', '15:00:00', 'Selesai', 'Demam anak');

SELECT 'KOTA' as tabel, COUNT(*)
FROM KOTA
UNION ALL
SELECT 'SPESIALISASI', COUNT(*)
FROM SPESIALISASI
UNION ALL
SELECT 'LOKASI', COUNT(*)
FROM LOKASI
UNION ALL
SELECT 'PASIEN', COUNT(*)
FROM PASIEN
UNION ALL
SELECT 'RUMAHSAKIT', COUNT(*)
FROM RUMAHSAKIT
UNION ALL
SELECT 'DOKTER', COUNT(*)
FROM DOKTER
UNION ALL
SELECT 'APPOINTMENT', COUNT(*)
FROM APPOINTMENT;