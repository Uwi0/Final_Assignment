CREATE TABLE KATEGORI_MENU
(
    id_kategori   SERIAL PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL,
    deskripsi     TEXT
);

CREATE TABLE MEJA
(
    id_meja    SERIAL PRIMARY KEY,
    nomor_meja VARCHAR(10) UNIQUE NOT NULL,
    kapasitas  INT                NOT NULL CHECK (kapasitas > 0),
    status     VARCHAR(20) DEFAULT 'Tersedia' CHECK (status IN ('Tersedia', 'Terisi', 'Reserved'))
);

CREATE TABLE MENU
(
    id_menu     SERIAL PRIMARY KEY,
    id_kategori INT            NOT NULL,
    nama_menu   VARCHAR(100)   NOT NULL,
    deskripsi   TEXT,
    harga_dasar DECIMAL(10, 2) NOT NULL,
    tersedia    BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_kategori) REFERENCES KATEGORI_MENU (id_kategori)
);

CREATE TABLE VARIAN_MENU
(
    id_varian      SERIAL PRIMARY KEY,
    id_menu        INT         NOT NULL,
    nama_varian    VARCHAR(50) NOT NULL,
    jenis_varian   VARCHAR(30) NOT NULL CHECK (jenis_varian IN ('Ukuran', 'Kepedasan', 'Topping')),
    harga_tambahan DECIMAL(10, 2) DEFAULT 0,
    FOREIGN KEY (id_menu) REFERENCES MENU (id_menu) ON DELETE CASCADE
);

CREATE TABLE PELANGGAN
(
    id_pelanggan   SERIAL PRIMARY KEY,
    nama_pelanggan VARCHAR(100)       NOT NULL,
    no_telepon     VARCHAR(20) UNIQUE NOT NULL,
    email          VARCHAR(100),
    alamat         TEXT,
    total_poin     INT DEFAULT 0
);

CREATE TABLE REWARD_PELANGGAN
(
    id_reward      SERIAL PRIMARY KEY,
    id_pelanggan   INT NOT NULL,
    tanggal_reward TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    poin_earned    INT NOT NULL,
    poin_used      INT       DEFAULT 0,
    keterangan     TEXT,
    FOREIGN KEY (id_pelanggan) REFERENCES PELANGGAN (id_pelanggan)
);

CREATE TABLE RESERVASI
(
    id_reservasi      SERIAL PRIMARY KEY,
    id_pelanggan      INT  NOT NULL,
    id_meja           INT  NOT NULL,
    tanggal_reservasi DATE NOT NULL,
    waktu_reservasi   TIME NOT NULL,
    jumlah_orang      INT  NOT NULL,
    status_reservasi  VARCHAR(20) DEFAULT 'Pending' CHECK (status_reservasi IN ('Pending', 'Confirmed', 'Cancelled', 'Completed')),
    catatan           TEXT,
    created_at        TIMESTAMP   DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pelanggan) REFERENCES PELANGGAN (id_pelanggan),
    FOREIGN KEY (id_meja) REFERENCES MEJA (id_meja)
);

CREATE TABLE PESANAN
(
    id_pesanan      SERIAL PRIMARY KEY,
    id_pelanggan    INT,
    id_reservasi    INT,
    tanggal_pesanan TIMESTAMP      DEFAULT CURRENT_TIMESTAMP,
    tipe_pesanan    VARCHAR(20)    DEFAULT 'Dine-in' CHECK (tipe_pesanan IN ('Dine-in', 'Takeaway')),
    subtotal        DECIMAL(12, 2) NOT NULL,
    diskon_poin     DECIMAL(10, 2) DEFAULT 0,
    total_bayar     DECIMAL(12, 2) NOT NULL,
    status_pesanan  VARCHAR(20)    DEFAULT 'Pending',
    FOREIGN KEY (id_pelanggan) REFERENCES PELANGGAN (id_pelanggan),
    FOREIGN KEY (id_reservasi) REFERENCES RESERVASI (id_reservasi)
);

CREATE TABLE DETAIL_PESANAN
(
    id_detail    SERIAL PRIMARY KEY,
    id_pesanan   INT            NOT NULL,
    id_menu      INT            NOT NULL,
    id_varian    INT,
    jumlah       INT            NOT NULL CHECK (jumlah > 0),
    harga_satuan DECIMAL(10, 2) NOT NULL,
    harga_varian DECIMAL(10, 2) DEFAULT 0,
    subtotal     DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pesanan) REFERENCES PESANAN (id_pesanan) ON DELETE CASCADE,
    FOREIGN KEY (id_menu) REFERENCES MENU (id_menu),
    FOREIGN KEY (id_varian) REFERENCES VARIAN_MENU (id_varian)
);

CREATE TABLE PAKET_CATERING
(
    id_paket        SERIAL PRIMARY KEY,
    nama_paket      VARCHAR(100)   NOT NULL,
    deskripsi       TEXT,
    harga_per_porsi DECIMAL(10, 2) NOT NULL,
    minimal_porsi   INT            NOT NULL,
    tersedia        BOOLEAN DEFAULT TRUE
);

CREATE TABLE DETAIL_PAKET_CATERING
(
    id_detail_paket  SERIAL PRIMARY KEY,
    id_paket         INT NOT NULL,
    id_menu          INT NOT NULL,
    jumlah_per_porsi INT DEFAULT 1,
    FOREIGN KEY (id_paket) REFERENCES PAKET_CATERING (id_paket) ON DELETE CASCADE,
    FOREIGN KEY (id_menu) REFERENCES MENU (id_menu)
);

CREATE TABLE CATERING
(
    id_catering       SERIAL PRIMARY KEY,
    id_pelanggan      INT            NOT NULL,
    id_paket          INT,
    tanggal_order     TIMESTAMP      DEFAULT CURRENT_TIMESTAMP,
    tanggal_acara     DATE           NOT NULL,
    lokasi_pengiriman TEXT           NOT NULL,
    jumlah_porsi      INT            NOT NULL,
    is_custom         BOOLEAN        DEFAULT FALSE,
    subtotal          DECIMAL(12, 2) NOT NULL,
    biaya_pengiriman  DECIMAL(10, 2) DEFAULT 0,
    total_harga       DECIMAL(12, 2) NOT NULL,
    status_catering   VARCHAR(20)    DEFAULT 'Pending' CHECK (status_catering IN
                                                              ('Pending', 'DP Paid', 'Lunas', 'Completed',
                                                               'Cancelled')),
    catatan           TEXT,
    FOREIGN KEY (id_pelanggan) REFERENCES PELANGGAN (id_pelanggan),
    FOREIGN KEY (id_paket) REFERENCES PAKET_CATERING (id_paket)
);

CREATE TABLE PEMBAYARAN_CATERING
(
    id_pembayaran    SERIAL PRIMARY KEY,
    id_catering      INT            NOT NULL,
    jenis_pembayaran VARCHAR(20)    NOT NULL CHECK (jenis_pembayaran IN ('DP', 'Pelunasan')),
    jumlah_bayar     DECIMAL(12, 2) NOT NULL,
    tanggal_bayar    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metode_bayar     VARCHAR(30)    NOT NULL,
    bukti_transfer   TEXT,
    FOREIGN KEY (id_catering) REFERENCES CATERING (id_catering) ON DELETE CASCADE
);

CREATE TABLE STOK_BAHAN
(
    id_bahan         SERIAL PRIMARY KEY,
    nama_bahan       VARCHAR(100)   NOT NULL,
    satuan           VARCHAR(20)    NOT NULL,
    stok_tersedia    DECIMAL(10, 2) NOT NULL,
    stok_minimum     DECIMAL(10, 2) NOT NULL,
    harga_per_satuan DECIMAL(10, 2),
    status_stok      VARCHAR(20) DEFAULT 'Aman' CHECK (status_stok IN ('Aman', 'Menipis', 'Habis'))
);

CREATE TABLE BAHAN_MENU
(
    id_bahan_menu     SERIAL PRIMARY KEY,
    id_menu           INT            NOT NULL,
    id_bahan          INT            NOT NULL,
    jumlah_dibutuhkan DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_menu) REFERENCES MENU (id_menu) ON DELETE CASCADE,
    FOREIGN KEY (id_bahan) REFERENCES STOK_BAHAN (id_bahan)
);

INSERT INTO KATEGORI_MENU (nama_kategori, deskripsi)
VALUES ('Appetizer', 'Makanan pembuka'),
       ('Main Course', 'Makanan utama'),
       ('Dessert', 'Makanan penutup'),
       ('Beverage', 'Minuman');

INSERT INTO MEJA (nomor_meja, kapasitas, status)
VALUES ('A1', 2, 'Tersedia'),
       ('A2', 4, 'Tersedia'),
       ('B1', 6, 'Tersedia'),
       ('B2', 8, 'Tersedia');

INSERT INTO MENU (id_kategori, nama_menu, deskripsi, harga_dasar)
VALUES (1, 'Spring Roll', 'Lumpia sayuran goreng', 35000),
       (2, 'Nasi Goreng Spesial', 'Nasi goreng dengan telur dan ayam', 45000),
       (2, 'Spaghetti Carbonara', 'Pasta dengan saus krim', 55000),
       (3, 'Es Krim Vanilla', 'Es krim vanilla premium', 25000),
       (4, 'Jus Alpukat', 'Jus alpukat segar', 20000);

INSERT INTO VARIAN_MENU (id_menu, nama_varian, jenis_varian, harga_tambahan)
VALUES (2, 'Jumbo', 'Ukuran', 10000),
       (2, 'Level 5', 'Kepedasan', 0),
       (2, 'Keju Extra', 'Topping', 8000),
       (3, 'Large', 'Ukuran', 15000);

INSERT INTO PELANGGAN (nama_pelanggan, no_telepon, email, alamat, total_poin)
VALUES ('John Doe', '081234567890', 'john@email.com', 'Jl. Sudirman 123', 150),
       ('Jane Smith', '082345678901', 'jane@email.com', 'Jl. Thamrin 456', 80);

INSERT INTO PAKET_CATERING (nama_paket, deskripsi, harga_per_porsi, minimal_porsi)
VALUES ('Paket Nusantara', 'Nasi kotak dengan lauk tradisional', 35000, 50),
       ('Paket Premium', 'Menu premium dengan appetizer dan dessert', 75000, 30);

INSERT INTO STOK_BAHAN (nama_bahan, satuan, stok_tersedia, stok_minimum, status_stok)
VALUES ('Beras', 'kg', 100, 20, 'Aman'),
       ('Ayam', 'kg', 15, 10, 'Menipis'),
       ('Telur', 'butir', 200, 50, 'Aman');

SELECT 'kategori_menu' as tabel, COUNT(*)
FROM KATEGORI_MENU
UNION ALL
SELECT 'meja', COUNT(*)
FROM MEJA
UNION ALL
SELECT 'menu', COUNT(*)
FROM MENU
UNION ALL
SELECT 'varian_menu', COUNT(*)
FROM VARIAN_MENU
UNION ALL
SELECT 'pelanggan', COUNT(*)
FROM PELANGGAN
UNION ALL
SELECT 'paket_catering', COUNT(*)
FROM PAKET_CATERING
UNION ALL
SELECT 'stok_bahan', COUNT(*)
FROM STOK_BAHAN;