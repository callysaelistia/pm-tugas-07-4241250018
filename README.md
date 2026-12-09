# Planner Tugas Kuliah — Tugas Rutin 7

## (a) Identitas
* Nama: Callysa Elistia
* NIM: 4241250018
* Kelas: PSIK 24C
* Program Studi: Ilmu Komputer — FMIPA Universitas Negeri Medan
* Mata Kuliah: Pemrograman Mobile (3KOM40215)

## (b) Tangkapan Layar Ketiga Halaman
### 1. Halaman Daftar Tugas & Filter
![Halaman Daftar Tugas](screenshots/daftar.png)

### 2. Halaman Form Tambah Tugas
![Halaman Form Tambah Tugas](screenshots/form.png)

### 3. Halaman Statistik Tugas
![Halaman Statistik Tugas](screenshots/statistik.png)

## (c) Diagram Letak State & Alasan
```text
                    [ ChangeNotifierProvider (TugasProvider) ]
                    App State (Bersama): daftar tugas, total,
                    selesai, aktif, persentase, CRUD tugas
                     /              |              \
                    v               v               v
       [ ShellScreen ]    [ DaftarTugasScreen ]  [ StatistikScreen ]
       select(jumlahAktif)  watch(semuaTugas)    watch(statistik)
                            + setState()         (baca app state)
                              (_filterAktif:
                               Semua/Aktif/Selesai)

       [ TambahTugasScreen ]
       read(TugasProvider) saat simpan
       + setState() (_tenggatDipilih)
       + initState() & dispose() (_judulController, _matkulController)