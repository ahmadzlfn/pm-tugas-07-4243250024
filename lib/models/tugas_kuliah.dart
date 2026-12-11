/// Model data untuk satu item tugas kuliah.
class TugasKuliah {
  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.mataKuliah,
    required this.tenggat,
    this.selesai = false,
  });

  final String id;
  final String judul;
  final String mataKuliah;
  final DateTime tenggat;
  final bool selesai;

  /// Membuat salinan objek dengan nilai baru pada atribut tertentu.
  TugasKuliah copyWith({
    String? id,
    String? judul,
    String? mataKuliah,
    DateTime? tenggat,
    bool? selesai,
  }) {
    return TugasKuliah(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      mataKuliah: mataKuliah ?? this.mataKuliah,
      tenggat: tenggat ?? this.tenggat,
      selesai: selesai ?? this.selesai,
    );
  }
}
