inventaris=# insert into perangkat (nama,nomor_seri,tanggal_beli,lokasi) values ('Laptop HP','ASUS001','2025-09-09',1);
ERROR:  nilai kunci ganda melanggar batasan unik « perangkat_nomor_seri_key »
DETAIL:  Kunci « (nomor_seri)=(ASUS001) » sudah ada.
inventaris=# insert into perbaikan (perangkat,keterangan,biaya) values ('Laptop Asus','Ganti LCD',-50000);
ERROR:  baris baru untuk relasi « perbaikan » melanggar pemeriksaan constraint « perbaikan_biaya_check »
DETAIL:  Baris gagal berisi (5, Laptop Asus, 2026-12-24, Ganti LCD, -50000.00)
inventaris=# insert into perangkat  (nama,nomor_seri,tanggal_beli,lokasi) values ('Laptop HP','HP006','2025-09-09',4);
INSERT 0 1
inventaris=# select * from perangkat;
 id |      nama       | nomor_seri | tanggal_beli | status_aktif | lokasi
----+-----------------+------------+--------------+--------------+--------
  1 | Laptop Asus     | ASUS001    | 2024-01-15   | t            | 1
  2 | Printer Epson   | EPS002     | 2023-06-20   | t            | 1
  3 | Komputer Lenovo | LEN003     | 2024-03-10   | t            | 2
  4 | Scanner Canon   | CAN004     | 2023-09-12   | t            | 2
  5 | Proyektor Epson | EPS005     | 2024-05-25   | t            | 3
  7 | Laptop HP       | HP006      | 2025-09-09   | t            | 4
(6 rows)


inventaris=# DROP row on table where id = 7;;
ERROR:  'sintaks error' pada atau didekat « row »
LINE 1: DROP row on table where id = 7;
             ^
inventaris=# DELETE FROM perangkat
inventaris-# WHERE id = 7;
DELETE 1
inventaris=# select * from perangkat
inventaris-# ;
 id |      nama       | nomor_seri | tanggal_beli | status_aktif | lokasi
----+-----------------+------------+--------------+--------------+--------
  1 | Laptop Asus     | ASUS001    | 2024-01-15   | t            | 1
  2 | Printer Epson   | EPS002     | 2023-06-20   | t            | 1
  3 | Komputer Lenovo | LEN003     | 2024-03-10   | t            | 2
  4 | Scanner Canon   | CAN004     | 2023-09-12   | t            | 2
  5 | Proyektor Epson | EPS005     | 2024-05-25   | t            | 3
(5 rows)


inventaris=# ALTER TABLE perangkat
inventaris-# ADD CONSTRAINT fk_perangkat_lokasi
inventaris-# FOREIGN KEY (lokasi)
inventaris-# REFERENCES lokasi(id);
ERROR:  constarint foreign key « fk_perangkat_lokasi » tidak dapat diterapkan
DETAIL:  Key columns "lokasi" of the referencing table and "id" of the referenced table are of incompatible types: character varying and integer.
inventaris=# \d lokasi;
                                   Table "public.lokasi"
 Column |         Type          | Collation | Nullable |              Default
--------+-----------------------+-----------+----------+------------------------------------
 id     | integer               |           | not null | nextval('lokasi_id_seq'::regclass)
 nama   | character varying(20) |           | not null |
Indexes:
    "lokasi_pkey" PRIMARY KEY, btree (id)
    "lokasi_nama_key" UNIQUE CONSTRAINT, btree (nama)


inventaris=# \d perangkat;
                                      Table "public.perangkat"
    Column    |         Type          | Collation | Nullable |                Default
--------------+-----------------------+-----------+----------+---------------------------------------
 id           | integer               |           | not null | nextval('perangkat_id_seq'::regclass)
 nama         | character varying(50) |           | not null |
 nomor_seri   | character varying(30) |           |          |
 tanggal_beli | date                  |           |          | now()
 status_aktif | boolean               |           |          | true
 lokasi       | character varying(30) |           |          |
Indexes:
    "perangkat_pkey" PRIMARY KEY, btree (id)
    "perangkat_nomor_seri_key" UNIQUE CONSTRAINT, btree (nomor_seri)


inventaris=# ALTER TABLE perangkat
inventaris-# ALTER COLUMN lokasi TYPE INTEGER
inventaris-# USING lokasi::INTEGER;
ALTER TABLE
inventaris=# ALTER TABLE perangkat
inventaris-# ADD CONSTRAINT fk_perangkat_lokasi
inventaris-# FOREIGN KEY (lokasi)
inventaris-# REFERENCES lokasi(id);
ALTER TABLE
inventaris=# \d perangkat
                                      Table "public.perangkat"
    Column    |         Type          | Collation | Nullable |                Default
--------------+-----------------------+-----------+----------+---------------------------------------
 id           | integer               |           | not null | nextval('perangkat_id_seq'::regclass)
 nama         | character varying(50) |           | not null |
 nomor_seri   | character varying(30) |           |          |
 tanggal_beli | date                  |           |          | now()
 status_aktif | boolean               |           |          | true
 lokasi       | integer               |           |          |
Indexes:
    "perangkat_pkey" PRIMARY KEY, btree (id)
    "perangkat_nomor_seri_key" UNIQUE CONSTRAINT, btree (nomor_seri)
Foreign-key constraints:
    "fk_perangkat_lokasi" FOREIGN KEY (lokasi) REFERENCES lokasi(id)


inventaris=# INSERT INTO perangkat
inventaris-# (nama, nomor_seri, tanggal_beli, lokasi)
inventaris-# VALUES
inventaris-# ('Laptop HP', 'HP006', '2025-09-09', 4);
ERROR:  insert atau update pada table « perangkat » menyalahin aturan foreign key « fk_perangkat_lokasi »
DETAIL:  Key (lokasi)=(4) tidak ada dalam table « lokasi ».
inventaris=#