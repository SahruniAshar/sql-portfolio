Database Inventaris Perangkat IT
Database PostgreSQL untuk mencatat perangkat IT kantor, lokasi penempatan perangkat, dan riwayat perbaikannya.

Masalah
Data perangkat yang disimpan dalam spreadsheet berisiko mengalami duplikasi, sedangkan riwayat perbaikan sulit ditelusuri dan dikelola secara terstruktur.

Rancangan
Database ini terdiri atas tiga tabel utama:

lokasi: menyimpan data lokasi atau ruangan kantor.

perangkat: menyimpan informasi perangkat IT, seperti nama, nomor seri, tanggal pembelian, status aktif, dan lokasi.

perbaikan: menyimpan riwayat perbaikan perangkat, tanggal perbaikan, keterangan, dan biaya.

Relasi antartabel:

Lokasi ke perangkat: one-to-many.

Perangkat ke perbaikan: one-to-many.

Aturan Data
Nomor seri tidak boleh kembar (UNIQUE).

Biaya perbaikan tidak boleh bernilai negatif (CHECK).

Perangkat harus berada di lokasi yang terdaftar (FOREIGN KEY).

Cara Menjalankan
Buat database dengan perintah CREATE DATABASE inventaris.

Masuk ke database menggunakan \c inventaris.

Jalankan file SQL secara berurutan:

sql
\i 01_schema.sql
\i 02_data.sql
\i 03_uji_aturan.sql

Yang Saya Pelajari
Melalui proyek ini, saya belajar membuat database menggunakan PostgreSQL, mulai dari membuat tabel, memasukkan data, hingga menghubungkan tabel menggunakan Primary Key dan Foreign Key. Saya juga memahami cara menerapkan aturan UNIQUE dan CHECK untuk menjaga konsistensi data. Selain itu, saya belajar menguji aturan database agar data yang tidak sesuai dapat ditolak oleh sistem.
