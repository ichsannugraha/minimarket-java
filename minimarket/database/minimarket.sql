CREATE DATABASE Minimarket;
USE Minimarket;

CREATE TABLE kategori
(
	id_kategori char(5) NOT NULL,
	nama_kategori varchar(20),
	PRIMARY KEY (id_kategori)
)
ENGINE = InnoDb;

CREATE TABLE barang
(
	kode_barang char(8) NOT NULL,
	nama_barang varchar(30),
	harga_barang int NOT NULL DEFAULT 0,
	id_kategori char(5) NOT NULL,
	PRIMARY KEY (kode_barang),
	FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori) ON DELETE CASCADE ON UPDATE CASCADE
)
ENGINE = InnoDb;

CREATE TABLE pegawai
(
	id_pegawai char(8) NOT NULL,
	nama_pegawai varchar (30) NOT NULL,
	alamat_pegawai varchar (30),
	notelp_pegawai varchar(12) NOT NULL,
	PRIMARY KEY (id_pegawai)
)
ENGINE = InnoDb;

CREATE TABLE pembeli
(
	id_pembeli char(8) NOT NULL,
	nama_pembeli varchar(30) NOT NULL,
	alamat_pembeli varchar(30),
	notelp_pembeli varchar(12) NOT NULL,
	PRIMARY KEY (id_pembeli)
)
ENGINE = InnoDb;

CREATE TABLE penjualan
(
	no_penjualan int NOT NULL AUTO_INCREMENT,
	tgl_transaksi date,
	id_pegawai char(8) NOT NULL,
	id_pembeli char(8),
	total double,
	bayar double,
	kembali double,
	pajak double,
	PRIMARY KEY (no_penjualan),
	FOREIGN KEY (id_pegawai) REFERENCES pegawai(id_pegawai) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY (id_pembeli) REFERENCES pembeli(id_pembeli) ON DELETE CASCADE ON UPDATE CASCADE
)
ENGINE = InnoDb;

CREATE TABLE detail_penjualan
(
	no_penjualan int NOT NULL,
	kode_barang char(8) NOT NULL,
	jumlah int,
	sub_total double,
	FOREIGN KEY (no_penjualan) REFERENCES penjualan(no_penjualan) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY (kode_barang) REFERENCES barang(kode_barang) ON DELETE CASCADE ON UPDATE CASCADE
)
ENGINE = InnoDb;
