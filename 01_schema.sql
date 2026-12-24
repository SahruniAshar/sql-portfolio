postgres=# create database inventaris;

postgres=# \c inventaris;
You are now connected to database "inventaris" as user "postgres".
inventaris=# create table lokasi (id serial primary key,nama varchar(20)  not null unique);

inventaris=# create table perangkat (id serial primary key, nama varchar(50) not null, nomor_seri numeric unique, tanggal_beli date default now(),status_aktif boolean default true, lokasi varchar(30));

inventaris=# create table perbaikan (id serial primary key, perangkat varchar(30) not null, tanggal date default now(), keterangan varchar(20)  not null, biaya numeric(12,2)  check (biaya >= 0));