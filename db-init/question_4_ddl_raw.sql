CREATE TABLE TRANSAKSI_BUKU
(
    id_transaksi    VARCHAR(10),
    tanggal         DATE,
    nama_pembeli    VARCHAR(100),
    alamat_pembeli  TEXT,
    kota            VARCHAR(50),
    no_telp         VARCHAR(20),
    email           VARCHAR(100),
    id_buku         VARCHAR(10),
    judul_buku      VARCHAR(200),
    pengarang       VARCHAR(100),
    penerbit        VARCHAR(100),
    tahun_terbit    INT,
    harga_buku      DECIMAL(10, 2),
    jumlah          INT,
    subtotal        DECIMAL(12, 2),
    total_transaksi DECIMAL(12, 2),
    metode_bayar    VARCHAR(30),
    status_bayar    VARCHAR(20)
);

INSERT INTO TRANSAKSI_BUKU
VALUES ('TRX001', '2024-01-15', 'Budi Santoso', 'Jl. Sudirman 123', 'Jakarta', '081234567890', 'budi@email.com',
        'BK001', 'Pemrograman Java', 'John Doe', 'Gramedia', 2023, 125000, 2, 250000, 420000, 'Transfer', 'Lunas'),
       ('TRX001', '2024-01-15', 'Budi Santoso', 'Jl. Sudirman 123', 'Jakarta', '081234567890', 'budi@email.com',
        'BK002', 'Database MySQL', 'Jane Smith', 'Erlangga', 2022, 85000, 2, 170000, 420000, 'Transfer', 'Lunas'),
       ('TRX002', '2024-01-16', 'Ani Wijaya', 'Jl. Thamrin 45', 'Bandung', '082345678901', 'ani@email.com',
        'BK001', 'Pemrograman Java', 'John Doe', 'Gramedia', 2023, 125000, 1, 125000, 210000, 'Cash', 'Lunas'),
       ('TRX002', '2024-01-16', 'Ani Wijaya', 'Jl. Thamrin 45', 'Bandung', '082345678901', 'ani@email.com',
        'BK003', 'Algoritma Pemrograman', 'John Doe', 'Informatika', 2021, 85000, 1, 85000, 210000, 'Cash', 'Lunas');

SELECT *
FROM TRANSAKSI_BUKU
ORDER BY id_transaksi, id_buku;