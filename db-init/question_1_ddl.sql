CREATE TABLE KATEGORI
(
    id_kategori        SERIAL PRIMARY KEY,
    nama_kategori      VARCHAR(100) NOT NULL,
    deskripsi_kategori TEXT
);

CREATE TABLE SUPPLIER
(
    id_supplier     SERIAL PRIMARY KEY,
    nama_supplier   VARCHAR(100) NOT NULL,
    kota_supplier   VARCHAR(100),
    rating_supplier CHAR(1) CHECK (rating_supplier IN ('A', 'B', 'C', 'D'))
);

CREATE TABLE WILAYAH
(
    id_wilayah   SERIAL PRIMARY KEY,
    nama_wilayah VARCHAR(100) NOT NULL,
    provinsi     VARCHAR(100) NOT NULL
);

CREATE TABLE PRODUK
(
    id_produk    SERIAL PRIMARY KEY,
    nama_produk  VARCHAR(200)   NOT NULL,
    id_kategori  INT            NOT NULL,
    harga_satuan DECIMAL(12, 2) NOT NULL,
    id_supplier  INT            NOT NULL,
    FOREIGN KEY (id_kategori) REFERENCES KATEGORI (id_kategori),
    FOREIGN KEY (id_supplier) REFERENCES SUPPLIER (id_supplier)
);

CREATE TABLE PELANGGAN
(
    id_pelanggan   SERIAL PRIMARY KEY,
    nama_pelanggan VARCHAR(100)        NOT NULL,
    email          VARCHAR(100) UNIQUE NOT NULL,
    id_wilayah     INT                 NOT NULL,
    FOREIGN KEY (id_wilayah) REFERENCES WILAYAH (id_wilayah)
);

CREATE TABLE TRANSAKSI
(
    id_transaksi      SERIAL PRIMARY KEY,
    id_pelanggan      INT            NOT NULL,
    id_produk         INT            NOT NULL,
    tanggal_transaksi DATE           NOT NULL,
    jumlah_beli       INT            NOT NULL CHECK (jumlah_beli > 0),
    total_harga       DECIMAL(15, 2) NOT NULL,
    metode_pembayaran VARCHAR(50)    NOT NULL,
    FOREIGN KEY (id_pelanggan) REFERENCES PELANGGAN (id_pelanggan),
    FOREIGN KEY (id_produk) REFERENCES PRODUK (id_produk)
);

INSERT INTO KATEGORI (nama_kategori, deskripsi_kategori)
VALUES ('Elektronik', 'Produk elektronik konsumen'),
       ('Fashion', 'Pakaian dan aksesoris'),
       ('Makanan', 'Produk makanan dan minuman');

INSERT INTO SUPPLIER (nama_supplier, kota_supplier, rating_supplier)
VALUES ('PT Elektronik Jaya', 'Surabaya', 'A'),
       ('CV Fashion Store', 'Jakarta', 'B'),
       ('UD Makanan Segar', 'Surabaya', 'A'),
       ('PT Supplier Utama', 'Bandung', 'C');

INSERT INTO WILAYAH (nama_wilayah, provinsi)
VALUES ('Bandung Kota', 'Jawa Barat'),
       ('Surabaya Timur', 'Jawa Timur'),
       ('Jakarta Selatan', 'DKI Jakarta'),
       ('Bekasi', 'Jawa Barat');

INSERT INTO PRODUK (nama_produk, id_kategori, harga_satuan, id_supplier)
VALUES ('Laptop ASUS', 1, 8500000, 1),
       ('TV Samsung 43"', 1, 4500000, 1),
       ('Kemeja Batik', 2, 250000, 2),
       ('Sepatu Sneakers', 2, 650000, 2),
       ('Kopi Arabica 1kg', 3, 150000, 3),
       ('Smartphone Xiaomi', 1, 3200000, 1);

INSERT INTO PELANGGAN (nama_pelanggan, email, id_wilayah)
VALUES ('Budi Santoso', 'budi@email.com', 1),
       ('Ani Wijaya', 'ani@email.com', 2),
       ('Citra Dewi', 'citra@email.com', 4),
       ('Doni Pratama', 'doni@email.com', 1);

INSERT INTO TRANSAKSI (id_pelanggan, id_produk, tanggal_transaksi, jumlah_beli, total_harga, metode_pembayaran)
VALUES (1, 1, '2024-01-15', 1, 8500000, 'Transfer Bank'),
       (1, 6, '2024-01-20', 2, 6400000, 'Transfer Bank'),
       (2, 2, '2024-01-10', 1, 4500000, 'Cash'),
       (3, 3, '2024-02-05', 5, 1250000, 'Transfer Bank'),
       (4, 4, '2024-01-25', 4, 2600000, 'Transfer Bank'),
       (2, 5, '2024-03-01', 3, 450000, 'Cash');

SELECT 'KATEGORI' as tabel, COUNT(*) as jumlah
FROM KATEGORI
UNION ALL
SELECT 'SUPPLIER', COUNT(*)
FROM SUPPLIER
UNION ALL
SELECT 'WILAYAH', COUNT(*)
FROM WILAYAH
UNION ALL
SELECT 'PRODUK', COUNT(*)
FROM PRODUK
UNION ALL
SELECT 'PELANGGAN', COUNT(*)
FROM PELANGGAN
UNION ALL
SELECT 'TRANSAKSI', COUNT(*)
FROM TRANSAKSI;