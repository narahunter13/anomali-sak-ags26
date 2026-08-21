# Anomali SAK Agustus 2026

Deteksi anomali data SAK Agustus 2026 menggunakan query SQL di FASIH-SM, kemudian digabungkan menjadi satu file Excel menggunakan Python.

## Daftar Isi

- [Persiapan](#persiapan)
- [Cara Pakai](#cara-pakai)
- [Struktur File](#struktur-file)
- [Format Output](#format-output)
- [Troubleshooting](#troubleshooting)

---

## Persiapan

### 1. Install Python

1. Buka https://www.python.org/downloads/
2. Klik tombol **Download Python 3.x.x** (versi terbaru)
3. Buka file installer yang sudah didownload
4. **PENTING**: Centang **"Add Python to PATH"** di bagian bawah installer
5. Klik **Install Now**
6. Tunggu hingga selesai, lalu klik **Close**

### 2. Install pandas

1. Buka **Command Prompt**:
   - Tekan `Windows + R`
   - Ketik `cmd`, lalu tekan Enter
2. Ketik perintah berikut, lalu tekan Enter:

```
pip install pandas openpyxl
```

3. Tunggu hingga proses instalasi selesai

### 3. Siapkan Folder Project

1. Buat folder baru, misalnya `D:\anomali_sak_ags26`
2. Copy semua file project ke dalam folder tersebut:
   - `gabung_anomali.py`
   - `part1.sql`
   - `part2.sql`
   - `part3.sql`

---

## Cara Pakai

### Langkah 1: Jalankan Query SQL di FASIH-SM

1. Buka FASIH-SM di browser
2. Buka menu **Query** atau **SQL**
3. Copy seluruh isi file `part1.sql`, paste ke kolom query, lalu jalankan
4. Export hasilnya ke Excel (`.xlsx`), beri nama **`Sheet1.xlsx`**
5. Ulangi untuk `part2.sql` → export sebagai **`Sheet2.xlsx`**
6. Ulangi untuk `part3.sql` → export sebagai **`Sheet3.xlsx`**

**Keterangan file SQL:**

| File | Grup Anomali | Kode Anomali |
|------|-------------|--------------|
| `part1.sql` | A - E | A1 s.d. E3 (22 anomali) |
| `part2.sql` | F - K | F1 s.d. K3 (18 anomali) |
| `part3.sql` | L - Q | L1 s.d. Q3 (18 anomali) |

> **Catatan:** Keterangan lengkap 58 anomali (A1–Q3) dapat dilihat di sheet **Anomali** pada file `data.xlsx`.

### Langkah 2: Siapkan `data.xlsx`

Buat file Excel bernama **`data.xlsx`** dengan 4 sheet berikut:

#### Sheet `Anomali`
Berisi kode anomali dan keterangannya.

| Anomali | Keterangan |
|---------|------------|
| A1 | [Pekerjaan Utama] ART bekerja pada lapangan usaha P. Administrasi... |
| A2 | [Pekerjaan Tambahan] ART bekerja pada lapangan usaha P. Administrasi... |
| ... | ... |
| Q3 | [Pengalaman Kerja] ART bekerja dengan jenis pekerjaan golongan... |

> Gunakan file `anomali_keterangan.xlsx` yang sudah tersedia sebagai referensi.

#### Sheet `Database`
Berisi data wilayah tugas PML dan PPL.

| NKS | Kecamatan | Kelurahan | SLS | PPL | PML |
|-----|-----------|-----------|-----|-----|-----|
| 60600019 | DEMPO SELATAN | LUBUK BUNTAK | RT 005 RW 002 | Fitri Musdalena | Sutri Apri Rahadi |

> **NKS** diisi hanya angka (tanpa suffix `/ BB` atau sejenisnya).

#### Sheet `Sheet1`
Paste hasil export dari `part1.sql`.

| nks | no_dsrt | namakrt | A1 | A2 | A3 | B1 | ... | E3 |
|-----|---------|---------|----|----|----|----|-----|----|

#### Sheet `Sheet3`
Paste hasil export dari `part3.sql`.

| nks | no_dsrt | namakrt | L1 | L2 | L3 | M1 | ... | Q3 |
|-----|---------|---------|----|----|----|----|-----|----|

> **Sheet2** tidak digunakan (kosongkan atau hapus). Jika `part2.sql` menghasilkan data, gabungkan ke Sheet1 atau Sheet3 sesuai kode anomalinya.

### Langkah 3: Jalankan Script

1. Letakkan file `data.xlsx` di folder yang sama dengan `gabung_anomali.py`
2. Buka **Command Prompt**
3. Masuk ke folder project:

```
cd D:\anomali_sak_ags26
```

4. Jalankan perintah:

```
python gabung_anomali.py
```

5. File output akan otomatis dibuat dengan nama format `[YYmmdd]_anomali_SAKAGS26.xlsx`

**Opsional — tentukan nama output sendiri:**

```
python gabung_anomali.py -o nama_output.xlsx
```

---

## Struktur File

```
anomali-sak-ags26/
├── gabung_anomali.py    # Script Python untuk menggabungkan hasil
├── part1.sql            # Query anomali grup A–E (jalankan di FASIH-SM)
├── part2.sql            # Query anomali grup F–K (jalankan di FASIH-SM)
├── part3.sql            # Query anomali grup L–Q (jalankan di FASIH-SM)
├── data.xlsx            # File input (siapkan sendiri)
├── anomali_keterangan.xlsx  # Referensi kode anomali + keterangan
└── readme.md            # Dokumentasi ini
```

---

## Format Output

File output berisi **satu sheet** (`Sheet1`) dengan kolom:

| Kolom | Keterangan |
|-------|------------|
| NKS | Nomor Kelompok Sampel |
| Kecamatan | Nama Kecamatan |
| Kelurahan | Nama Kelurahan/Desa |
| SLS | Satuan Lingkungan Setempat |
| No DSRT | Nomor DSRT |
| Nama KRT | Nama Kepala Rumah Tangga |
| PML | Petugas Pencacah Lapangan |
| PPL | Petugas Pemutakhiran Lapangan |
| Anomali | Kode anomali yang terdeteksi (A1–Q3) |
| Keterangan | Penjelasan singkat anomali |

**Contoh output:**

| NKS | Kecamatan | ... | No DSRT | Nama KRT | Anomali | Keterangan |
|-----|-----------|-----|---------|----------|---------|------------|
| 10100015 / E+ | DEMPO SELATAN | ... | 1 | DIDIANTO | C3 | [Pekerjaan Utama] ART tergolong bekerja tetapi kode KBLI kosong |
| 10100015 / E+ | DEMPO SELATAN | ... | 1 | DIDIANTO | C4 | [Pekerjaan Utama] ART tergolong bekerja tetapi kode KBJI kosong |

> Jika satu NKS/DSRT memiliki beberapa anomali, masing-masing anomali akan ditampilkan sebagai baris terpisah.

---

## Troubleshooting

### "pip is not recognized"
Python belum terinstall atau belum ditambahkan ke PATH. Ulangi langkah install Python dan **centang "Add Python to PATH"**.

### "ModuleNotFoundError: No module named 'pandas'"
Jalankan perintah berikut di Command Prompt:

```
pip install pandas openpyxl
```

### "FileNotFoundError" atau "Sheet not found"
- Pastikan file `data.xlsx` berada di folder yang sama dengan `gabung_anomali.py`
- Pastikan nama sheet sudah benar: `Anomali`, `Database`, `Sheet1`, `Sheet3`

### "Permission denied" saat menyimpan output
Tutup file Excel output yang sedang terbuka, lalu jalankan ulang script.

### Hasil anomali kosong
- Pastikan kolom anomali di Sheet1/Sheet3 bernilai `1` (terdeteksi) atau `0` (tidak terdeteksi)
- Pastikan NKS di sheet Database hanya berisi angka (tanpa suffix)

---

## Referensi

- Keterangan anomali: http://s.bps.go.id/anomali_sakernas_ags26
