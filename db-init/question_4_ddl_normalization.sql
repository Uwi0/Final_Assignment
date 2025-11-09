CREATE TABLE PEMBELI
(
    email          VARCHAR(100) PRIMARY KEY,
    nama_pembeli   VARCHAR(100) NOT NULL,
    alamat_pembeli TEXT,
    kota           VARCHAR(50),
    no_telp        VARCHAR(20)
);

CREATE TABLE PENGARANG
(
    id_pengarang   SERIAL PRIMARY KEY,
    nama_pengarang VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE PENERBIT
(
    id_penerbit   SERIAL PRIMARY KEY,
    nama_penerbit VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE BUKU
(
    id_buku      VARCHAR(10) PRIMARY KEY,
    judul_buku   VARCHAR(200)   NOT NULL,
    id_pengarang INT            NOT NULL,
    id_penerbit  INT            NOT NULL,
    tahun_terbit INT,
    harga_buku   DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pengarang) REFERENCES PENGARANG (id_pengarang),
    FOREIGN KEY (id_penerbit) REFERENCES PENERBIT (id_penerbit)
);

CREATE TABLE TRANSAKSI
(
    id_transaksi    VARCHAR(10) PRIMARY KEY,
    tanggal         DATE           NOT NULL,
    email           VARCHAR(100)   NOT NULL,
    total_transaksi DECIMAL(12, 2) NOT NULL,
    metode_bayar    VARCHAR(30)    NOT NULL,
    status_bayar    VARCHAR(20)    NOT NULL,
    FOREIGN KEY (email) REFERENCES PEMBELI (email)
);

CREATE TABLE DETAIL_TRANSAKSI
(
    id_transaksi VARCHAR(10)    NOT NULL,
    id_buku      VARCHAR(10)    NOT NULL,
    jumlah       INT            NOT NULL CHECK (jumlah > 0),
    subtotal     DECIMAL(12, 2) NOT NULL,
    PRIMARY KEY (id_transaksi, id_buku),
    FOREIGN KEY (id_transaksi) REFERENCES TRANSAKSI (id_transaksi) ON DELETE CASCADE,
    FOREIGN KEY (id_buku) REFERENCES BUKU (id_buku)
);
