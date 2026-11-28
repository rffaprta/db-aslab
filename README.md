# 🧪 db_aslab — Database Sistem Informasi Asisten Laboratorium

Database **MySQL** untuk mengelola kegiatan praktikum di laboratorium: data dosen, mata kuliah, jadwal pertemuan, penugasan asisten laboratorium (aslab), presensi mahasiswa, tugas, dan penilaian. Dilengkapi **stored procedure**, **trigger**, dan **view** agar data tetap konsisten dan laporan bisa diambil dengan satu query.

> Tugas Proyek Database Administration — Program Studi Informatika, Fakultas Ilmu Komputer, Universitas Singaperbangsa Karawang (UNSIKA).

---

## 📌 Daftar Isi

- [Fitur](#-fitur)
- [Teknologi](#-teknologi)
- [Struktur Database](#-struktur-database)
- [ERD](#-erd)
- [Stored Procedure, Trigger, dan View](#-stored-procedure-trigger-dan-view)
- [Cara Instalasi](#-cara-instalasi)
- [Contoh Penggunaan](#-contoh-penggunaan)
- [Struktur Repository](#-struktur-repository)
- [Anggota Kelompok](#-anggota-kelompok)

---

## ✨ Fitur

- **Master data**: dosen, mata kuliah, aslab, dan mahasiswa.
- **Penjadwalan praktikum**: pertemuan ke-berapa, tanggal, jam, ruangan, serta aslab yang bertugas.
- **Presensi**: status `HADIR`, `IZIN`, `SAKIT`, `ALPA`, dengan pencegahan presensi ganda.
- **Tugas**: dibuat oleh aslab yang ditugaskan, dikumpulkan mahasiswa berupa tautan file.
- **Penilaian**: nilai `TUGAS`, `UTS`, dan `UAS` beserta aslab yang menilai.
- **Laporan otomatis** lewat view: jadwal aslab, rekap kehadiran, dan rekap nilai.

## 🛠 Teknologi

| Komponen | Keterangan |
|---|---|
| DBMS | MySQL 8.0.30 |
| Storage engine | InnoDB |
| Character set | utf8mb4 (`utf8mb4_unicode_ci`) |
| Alat bantu | phpMyAdmin 5.2.0 |

## 🗂 Struktur Database

Database memiliki **11 tabel** dan **3 view**.

| No | Tabel | Fungsi |
|---|---|---|
| 1 | `dosen` | Data dosen |
| 2 | `mata_kuliah` | Mata kuliah dan dosen pengampu |
| 3 | `praktikum` | Praktikum milik mata kuliah per semester |
| 4 | `jadwal_praktikum` | Jadwal tiap pertemuan |
| 5 | `aslab` | Data asisten laboratorium (status `KOOR` / `ASLAB`) |
| 6 | `penugasan_aslab` | Penempatan aslab pada jadwal |
| 7 | `mahasiswa` | Data mahasiswa peserta |
| 8 | `presensi_mahasiswa` | Kehadiran mahasiswa per jadwal |
| 9 | `tugas` | Tugas yang dibuat aslab |
| 10 | `pengumpulan_tugas` | Pengumpulan tugas oleh mahasiswa |
| 11 | `penilaian` | Nilai tugas, UTS, dan UAS |

## 🔗 ERD

```mermaid
erDiagram
    dosen ||--o{ mata_kuliah : mengampu
    mata_kuliah ||--o{ praktikum : memiliki
    praktikum ||--o{ jadwal_praktikum : terdiri_dari
    jadwal_praktikum ||--o{ penugasan_aslab : ditangani
    aslab ||--o{ penugasan_aslab : bertugas
    jadwal_praktikum ||--o{ presensi_mahasiswa : dicatat
    mahasiswa ||--o{ presensi_mahasiswa : hadir
    jadwal_praktikum ||--o{ tugas : memiliki
    aslab ||--o{ tugas : membuat
    tugas ||--o{ pengumpulan_tugas : dikumpulkan
    mahasiswa ||--o{ pengumpulan_tugas : mengumpulkan
    mahasiswa ||--o{ penilaian : dinilai
    tugas |o--o{ penilaian : nilai_tugas
    praktikum |o--o{ penilaian : nilai_ujian
    aslab |o--o{ penilaian : penilai
```

## ⚙️ Stored Procedure, Trigger, dan View

| Objek | Jenis | Fungsi |
|---|---|---|
| `sp_catat_presensi` | Stored procedure | Mencatat presensi dan menolak jika mahasiswa sudah presensi pada jadwal yang sama |
| `trg_tugas_cek_aslab` | Trigger (BEFORE INSERT `tugas`) | Tugas hanya bisa dibuat aslab yang ditugaskan pada jadwal tersebut |
| `trg_penilaian_cek_aslab` | Trigger (BEFORE INSERT `penilaian`) | Memastikan data nilai lengkap dan penilai mengampu praktikum terkait |
| `trg_penilaian_cek_jenis_upd` | Trigger (BEFORE UPDATE `penilaian`) | Memastikan aturan kelengkapan data nilai tetap berlaku saat diubah |
| `v_jadwal_aslab` | View | Jadwal tiap aslab |
| `v_rekap_kehadiran` | View | Rekap hadir/izin/sakit/alpa dan persentase kehadiran per mahasiswa |
| `v_rekap_nilai` | View | Rata-rata tugas, UTS, dan UAS per mahasiswa |

## 🚀 Cara Instalasi

**Prasyarat:** MySQL 8.x (atau XAMPP/Laragon yang menyertakan MySQL) dan Git.

### 1. Clone repository

```bash
git clone https://github.com/[username]/[nama-repository].git
cd [nama-repository]
```

### 2. Buat database dan import

**Lewat terminal:**

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS db_aslab"
mysql -u root -p db_aslab < db_aslab.sql
```

**Lewat phpMyAdmin:**

1. Buka phpMyAdmin, buat database baru bernama `db_aslab`.
2. Pilih database tersebut, buka tab **Import**.
3. Pilih file `db_aslab.sql`, lalu klik **Go**.

### 3. Cek hasil

```sql
USE db_aslab;
SHOW TABLES;
```

Seharusnya muncul 11 tabel dan 3 view.

## 💡 Contoh Penggunaan

**Mencatat presensi**

```sql
CALL sp_catat_presensi(2, 2, 'HADIR');
-- Jika diulang untuk jadwal & mahasiswa yang sama:
-- ERROR: Mahasiswa sudah melakukan presensi pada jadwal ini
```

**Membuat tugas (hanya oleh aslab yang ditugaskan)**

```sql
INSERT INTO tugas (jadwal_id, aslab_id, judul, deskripsi, deadline)
VALUES (2, 2, 'Tugas 2 - Normalisasi', 'Normalisasi tabel sampai 3NF', '2026-11-21 23:59:00');
```

**Memberi nilai**

```sql
INSERT INTO penilaian (mahasiswa_id, tugas_id, praktikum_id, jenis, nilai, dinilai_oleh)
VALUES (2, 1, NULL, 'TUGAS', 90, 2);
```

**Melihat laporan**

```sql
SELECT * FROM v_jadwal_aslab WHERE aslab_id = 2;
SELECT nama_mahasiswa, hadir, izin, sakit, alpa, persen_hadir FROM v_rekap_kehadiran;
SELECT nama_mahasiswa, rata_tugas, uts, uas FROM v_rekap_nilai;
```

## 📁 Struktur Repository

```
.
├── db_aslab.sql        # Dump database (struktur, data contoh, procedure, trigger, view)
├── README.md           # Dokumentasi ini
└── docs/
    └── Laporan_Proyek_Basis_Data_ASLAB.docx   # Laporan lengkap proyek
```

## 👥 Anggota Kelompok

**Kelompok [Nomor Kelompok]**

| No | Nama | NPM |
|---|---|---|
| 1 | [Nama Anggota 1] | [NPM Anggota 1] |
| 2 | [Nama Anggota 2] | [NPM Anggota 2] |
| 3 | [Nama Anggota 3] | [NPM Anggota 3] |

---

Dibuat untuk keperluan tugas perkuliahan Basis Data — Universitas Singaperbangsa Karawang.
