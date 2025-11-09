--question 1a
SELECT p.nama_produk
FROM PRODUK p
         JOIN SUPPLIER s ON p.id_supplier = s.id_supplier
WHERE s.rating_supplier = 'A'
  AND s.kota_supplier = 'Surabaya';

-- question 1b
SELECT DISTINCT pl.nama_pelanggan
FROM PELANGGAN pl
         JOIN WILAYAH w ON pl.id_wilayah = w.id_wilayah
         JOIN TRANSAKSI t ON pl.id_pelanggan = t.id_pelanggan
         JOIN PRODUK p ON t.id_produk = p.id_produk
WHERE w.provinsi = 'Jawa Barat'
  AND p.harga_satuan > 100000;

-- question 1c
SELECT DISTINCT p.nama_produk
FROM PRODUK p
         JOIN KATEGORI k ON p.id_kategori = k.id_kategori
         JOIN TRANSAKSI t ON p.id_produk = t.id_produk
WHERE k.nama_kategori = 'Elektronik'
  AND t.metode_pembayaran = 'Transfer Bank'
  AND t.tanggal_transaksi BETWEEN '2024-01-01' AND '2024-01-31';

-- question 1d
SELECT DISTINCT pl.email
FROM PELANGGAN pl
         JOIN TRANSAKSI t ON pl.id_pelanggan = t.id_pelanggan
         JOIN PRODUK p ON t.id_produk = p.id_produk
         JOIN SUPPLIER s ON p.id_supplier = s.id_supplier
WHERE s.rating_supplier IN ('A', 'B')
  AND t.jumlah_beli > 3;

-- question 1e
SELECT
    pl.nama_pelanggan,
    pl.email,
    w.nama_wilayah,
    w.provinsi,
    p.nama_produk,
    k.nama_kategori,
    s.nama_supplier,
    s.kota_supplier,
    s.rating_supplier,
    t.tanggal_transaksi,
    t.jumlah_beli,
    t.total_harga,
    t.metode_pembayaran
FROM TRANSAKSI t
         JOIN PELANGGAN pl ON t.id_pelanggan = pl.id_pelanggan
         JOIN WILAYAH w ON pl.id_wilayah = w.id_wilayah
         JOIN PRODUK p ON t.id_produk = p.id_produk
         JOIN KATEGORI k ON p.id_kategori = k.id_kategori
         JOIN SUPPLIER s ON p.id_supplier = s.id_supplier
WHERE t.total_harga > 500000;