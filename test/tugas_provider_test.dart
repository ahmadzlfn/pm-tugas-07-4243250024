import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_07_4243250024/models/tugas_kuliah.dart';
import 'package:pm_tugas_07_4243250024/providers/tugas_provider.dart';

void main() {
  test('tambah tugas memperbarui daftar, jumlah aktif, dan memicu listener',
      () {
    final provider = TugasProvider();
    var notifikasi = 0;
    provider.addListener(() => notifikasi++);

    provider.tambah(
      TugasKuliah(
        id: 't1',
        judul: 'Tugas Rutin 7',
        mataKuliah: 'Pemrograman Mobile',
        tenggat: DateTime(2026, 12, 18),
      ),
    );

    expect(provider.totalTugas, 1);
    expect(provider.jumlahAktif, 1);
    expect(provider.jumlahSelesai, 0);
    expect(provider.persentaseSelesai, 0.0);
    expect(notifikasi, 1);
  });

  test('tandaiSelesai mengubah status tugas dan menghitung statistik', () {
    final provider = TugasProvider();
    provider.tambah(
      TugasKuliah(
        id: 't1',
        judul: 'Tugas 1',
        mataKuliah: 'Pemrograman Mobile',
        tenggat: DateTime(2026, 12, 18),
      ),
    );
    provider.tambah(
      TugasKuliah(
        id: 't2',
        judul: 'Tugas 2',
        mataKuliah: 'Basis Data',
        tenggat: DateTime(2026, 12, 20),
      ),
    );

    provider.tandaiSelesai('t1');

    expect(provider.jumlahSelesai, 1);
    expect(provider.jumlahAktif, 1);
    expect(provider.persentaseSelesai, 50.0);

    // Toggle kembali ke belum selesai
    provider.tandaiSelesai('t1');
    expect(provider.jumlahSelesai, 0);
    expect(provider.jumlahAktif, 2);
    expect(provider.persentaseSelesai, 0.0);
  });

  test('hapus tugas memperbarui total, jumlah aktif, dan persentase', () {
    final provider = TugasProvider();
    provider.tambah(
      TugasKuliah(
        id: 't1',
        judul: 'Tugas 1',
        mataKuliah: 'Pemrograman Mobile',
        tenggat: DateTime(2026, 12, 18),
      ),
    );
    provider.tambah(
      TugasKuliah(
        id: 't2',
        judul: 'Tugas 2',
        mataKuliah: 'Basis Data',
        tenggat: DateTime(2026, 12, 20),
        selesai: true,
      ),
    );

    provider.hapus('t1');
    expect(provider.totalTugas, 1);
    expect(provider.jumlahAktif, 0);
    expect(provider.jumlahSelesai, 1);
    expect(provider.persentaseSelesai, 100.0);

    provider.hapus('t2');
    expect(provider.totalTugas, 0);
    expect(provider.persentaseSelesai, 0.0);
  });
}
