# Planner Tugas Kuliah dengan State Management

Aplikasi pencatat tugas kuliah berbasis Flutter untuk **Tugas Rutin 7** mata kuliah Pemrograman Mobile (3KOM40215).

## a. Identitas Mahasiswa

- **Nama:** Ahmad Zulfan Hafiz Harahap
- **NIM:** 4243250024
- **Kelas:** PSIK24D
- **Mata Kuliah:** Pemrograman Mobile

## b. Tangkapan Layar Aplikasi

| Halaman Daftar Tugas | Halaman Form Tambah Tugas | Halaman Statistik |
| :---: | :---: | :---: |
| ![Daftar Tugas](screenshots/daftar_tugas.png) | ![Tambah Tugas](screenshots/tambah_tugas.png) | ![Statistik](screenshots/statistik.png) |

## c. Diagram Penempatan State (Lokal vs Bersama)

```mermaid
flowchart TD
    Root["ChangeNotifierProvider<br/>(TugasProvider - State Bersama)"] --> Shell["KerangkaNavigasi<br/>Badge jumlahAktif via context.select"]
    Root --> Form["HalamanTambahTugas<br/>tambah() via context.read"]
    Shell --> Daftar["HalamanDaftarTugas<br/>daftarTugas via context.watch"]
    Shell --> Stat["HalamanStatistik<br/>statistik via context.watch"]
    Daftar --> LocalFilter["Ephemeral State Lokal (setState)<br/>_filter: Semua / Aktif / Selesai"]
    Form --> LocalCtrl["Lifecycle Controller Lokal<br/>_judulController & _mataKuliahController<br/>(initState & dispose)"]
```

**Alasan Penempatan State:**
- **State Bersama (`TugasProvider` dengan `ChangeNotifier`):** Daftar tugas (`_daftarTugas`) serta ringkasan statistik (`totalTugas`, `jumlahSelesai`, `jumlahAktif`, `persentaseSelesai`) dibutuhkan sekaligus oleh `KerangkaNavigasi` (badge), `HalamanDaftarTugas`, `HalamanTambahTugas`, dan `HalamanStatistik` yang berada di cabang `go_router` berbeda. Menaruhnya di atas pohon widget mencegah *prop drilling* dan menjaga sinkronisasi data otomatis.
- **State Lokal (`setState`):** Status `FilterChip` (`_filter`) hanya memengaruhi tampilan `HalamanDaftarTugas` sehingga cukup dikelola sebagai *ephemeral state* lokal.

## d. Penjelasan Lifecycle `StatefulWidget` dan Pemilihan `Provider`

Pada halaman formulir tambah tugas (`HalamanTambahTugas`), pengelolaan `TextEditingController` memanfaatkan dua method utama dalam lifecycle `StatefulWidget`, yaitu `initState()` dan `dispose()`. Method `initState()` dipanggil tepat satu kali ketika objek `State` pertama kali dibuat dan masuk ke pohon widget, sehingga menjadi tempat yang ideal untuk menginisialisasi `_judulController` dan `_mataKuliahController` tanpa membuatnya berulang kali setiap kali `build()` berjalan. Sebaliknya, method `dispose()` dipanggil satu kali ketika widget dihapus secara permanen dari pohon widget, misalnya saat pengguna menekan tombol simpan atau kembali ke halaman sebelumnya. Pemanggilan `dispose()` pada kedua `TextEditingController` di dalam method ini wajib dilakukan agar listener internal dan alokasi memori yang dipegang controller dilepaskan dengan bersih sehingga aplikasi terhindar dari *memory leak*.

Untuk state bersama, proyek ini memilih `Provider` dengan `ChangeNotifier` dibandingkan `Cubit`. Aplikasi Planner Tugas Kuliah memiliki skala fitur menengah dengan tiga operasi inti yang lugas (`tambah`, `tandaiSelesai`, dan `hapus`), sehingga `Provider` menawarkan kurva belajar yang ringkas dan *boilerplate* minimal tanpa perlu mendefinisikan kelas state *immutable* maupun event terpisah. Melalui `context.watch`, `context.read`, dan `context.select` pada badge navigasi, UI tetap efisien karena hanya widget yang berkepentingan saja yang dibangun ulang saat daftar tugas berubah. Selain itu, kelas `TugasProvider` hanya bergantung pada `package:flutter/foundation.dart`, sehingga logika bisnis dan perhitungan statistik tetap terpisah dari UI dan mudah diuji menggunakan unit test standar.

## e. Pernyataan Penggunaan AI

Sebagian kerangka kode Flutter, unit test, dan struktur dokumentasi `README.md` pada repository ini disusun dengan bantuan asisten AI generatif sebagai alat bantu penulisan kode, kemudian diperiksa dan disesuaikan kembali.
