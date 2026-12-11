import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/tugas_kuliah.dart';

/// State bersama untuk mengelola daftar tugas kuliah dengan Provider.
/// Dipisahkan dari UI agar logika bisnis mudah diuji dengan unit test.
class TugasProvider extends ChangeNotifier {
  TugasProvider({List<TugasKuliah>? tugasAwal})
      : _daftarTugas = List<TugasKuliah>.from(tugasAwal ?? const []);

  final List<TugasKuliah> _daftarTugas;

  /// Daftar tugas bersifat read-only agar perubahan hanya lewat method provider.
  UnmodifiableListView<TugasKuliah> get daftarTugas =>
      UnmodifiableListView(_daftarTugas);

  /// Jumlah seluruh tugas yang tersimpan.
  int get totalTugas => _daftarTugas.length;

  /// Jumlah tugas yang sudah ditandai selesai.
  int get jumlahSelesai => _daftarTugas.where((t) => t.selesai).length;

  /// Jumlah tugas yang masih aktif (belum selesai).
  int get jumlahAktif => _daftarTugas.where((t) => !t.selesai).length;

  /// Persentase penyelesaian tugas (0.0 sampai 100.0).
  double get persentaseSelesai =>
      totalTugas == 0 ? 0.0 : (jumlahSelesai / totalTugas) * 100.0;

  /// Menambahkan tugas baru ke state bersama.
  void tambah(TugasKuliah tugas) {
    _daftarTugas.add(tugas);
    notifyListeners();
  }

  /// Mengubah status selesai tugas berdasarkan [id] (toggle).
  void tandaiSelesai(String id) {
    final indeks = _daftarTugas.indexWhere((t) => t.id == id);
    if (indeks == -1) return;

    final tugasLama = _daftarTugas[indeks];
    _daftarTugas[indeks] = tugasLama.copyWith(selesai: !tugasLama.selesai);
    notifyListeners();
  }

  /// Menghapus tugas berdasarkan [id].
  void hapus(String id) {
    final panjangAwal = _daftarTugas.length;
    _daftarTugas.removeWhere((t) => t.id == id);
    if (_daftarTugas.length != panjangAwal) {
      notifyListeners();
    }
  }
}
