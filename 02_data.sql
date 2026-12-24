INSERT INTO lokasi (nama) VALUES
('Ruang Administrasi'),
('Ruang Keuangan'),
('Ruang Teknologi Informasi');

ALTER TABLE perangkat
ALTER COLUMN nomor_seri TYPE VARCHAR(30);

INSERT INTO perangkat (nama, nomor_seri, tanggal_beli, lokasi) VALUES
('Laptop Asus', 'ASUS001', '2024-01-15', 1),
('Printer Epson', 'EPS002', '2023-06-20', 1),
('Komputer Lenovo', 'LEN003', '2024-03-10', 2),
('Scanner Canon', 'CAN004', '2023-09-12', 2),
('Proyektor Epson', 'EPS005', '2024-05-25', 3);

INSERT INTO perbaikan (perangkat, tanggal, keterangan, biaya) VALUES
('Laptop Asus', '2026-01-10', 'Ganti keyboard', 350000),
('Printer Epson', '2026-02-15', 'Perbaikan tinta', 150000),
('Komputer Lenovo', '2026-03-05', 'Ganti RAM', 450000),
('Scanner Canon', '2026-04-12', 'Perbaikan sensor', 200000);

