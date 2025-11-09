-- question 2 a
SELECT d.nama_dokter
FROM DOKTER d
         JOIN SPESIALISASI s ON d.id_spesialisasi = s.id_spesialisasi
         JOIN RUMAHSAKIT r ON d.id_rumahsakit = r.id_rumahsakit
WHERE s.kategori_spesialisasi = 'Bedah'
  AND r.tipe_rumahsakit = 'Tipe A';

-- question 2 b
SELECT DISTINCT p.nama_pasien
FROM PASIEN p
         JOIN KOTA k ON p.id_kota = k.id_kota
         JOIN APPOINTMENT a ON p.id_pasien = a.id_pasien
         JOIN DOKTER d ON a.id_dokter = d.id_dokter
         JOIN SPESIALISASI s ON d.id_spesialisasi = s.id_spesialisasi
WHERE k.provinsi = 'Jawa Timur'
  AND s.nama_spesialisasi = 'Kardiologi'
  AND a.tanggal_appointment BETWEEN '2024-01-01' AND '2024-01-31';

-- question 2 c
SELECT DISTINCT d.nama_dokter
FROM DOKTER d
         JOIN APPOINTMENT a ON d.id_dokter = a.id_dokter
         JOIN RUMAHSAKIT r ON d.id_rumahsakit = r.id_rumahsakit
         JOIN LOKASI l ON r.id_lokasi = l.id_lokasi
WHERE a.keluhan ILIKE '%Jantung%'
  AND l.kota_rs = 'Surabaya'
  AND a.status_appointment = 'Selesai';

-- question 2 d
SELECT DISTINCT r.nama_rumahsakit
FROM RUMAHSAKIT r
         JOIN DOKTER d ON r.id_rumahsakit = d.id_rumahsakit
         JOIN SPESIALISASI s ON d.id_spesialisasi = s.id_spesialisasi
WHERE r.tipe_rumahsakit = 'Tipe B'
  AND d.tahun_praktik > 2010
  AND s.nama_spesialisasi = 'Pediatri';

-- question 2 e
SELECT
    p.nama_pasien,
    p.tanggal_lahir,
    p.no_telepon,
    k.nama_kota,
    k.provinsi,
    d.nama_dokter,
    s.nama_spesialisasi,
    s.kategori_spesialisasi,
    d.tahun_praktik,
    r.nama_rumahsakit,
    r.tipe_rumahsakit,
    l.alamat as alamat_rs,
    l.kota_rs,
    l.kecamatan,
    a.tanggal_appointment,
    a.waktu_appointment,
    a.status_appointment,
    a.keluhan
FROM APPOINTMENT a
         JOIN PASIEN p ON a.id_pasien = p.id_pasien
         JOIN KOTA k ON p.id_kota = k.id_kota
         JOIN DOKTER d ON a.id_dokter = d.id_dokter
         JOIN SPESIALISASI s ON d.id_spesialisasi = s.id_spesialisasi
         JOIN RUMAHSAKIT r ON d.id_rumahsakit = r.id_rumahsakit
         JOIN LOKASI l ON r.id_lokasi = l.id_lokasi
WHERE a.status_appointment = 'Selesai'
  AND a.tanggal_appointment > '2024-03-01';