import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/tugas_kuliah.dart';
import '../providers/tugas_provider.dart';

/// Pilihan filter daftar tugas (ephemeral state lokal halaman ini).
enum FilterTugas { semua, aktif, selesai }

/// Halaman utama daftar tugas kuliah.
/// Status filter dikelola secara lokal dengan [setState], sedangkan daftar tugas
/// dibaca dari state bersama [TugasProvider].
class HalamanDaftarTugas extends StatefulWidget {
  const HalamanDaftarTugas({super.key});

  @override
  State<HalamanDaftarTugas> createState() => _HalamanDaftarTugasState();
}

class _HalamanDaftarTugasState extends State<HalamanDaftarTugas> {
  FilterTugas _filter = FilterTugas.semua;

  List<TugasKuliah> _terapkanFilter(List<TugasKuliah> semuaTugas) {
    switch (_filter) {
      case FilterTugas.semua:
        return semuaTugas;
      case FilterTugas.aktif:
        return semuaTugas.where((t) => !t.selesai).toList();
      case FilterTugas.selesai:
        return semuaTugas.where((t) => t.selesai).toList();
    }
  }

  String _formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    return '$hari/$bulan/${tanggal.year}';
  }

  @override
  Widget build(BuildContext context) {
    // Mendengarkan perubahan daftar tugas dari state bersama.
    final semuaTugas = context.watch<TugasProvider>().daftarTugas;
    final tugasTersaring = _terapkanFilter(semuaTugas);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas Kuliah'),
      ),
      body: Column(
        children: [
          // Baris FilterChip menggunakan ephemeral state lokal (_filter).
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Semua'),
                  selected: _filter == FilterTugas.semua,
                  onSelected: (_) => setState(() => _filter = FilterTugas.semua),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Aktif'),
                  selected: _filter == FilterTugas.aktif,
                  onSelected: (_) => setState(() => _filter = FilterTugas.aktif),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Selesai'),
                  selected: _filter == FilterTugas.selesai,
                  onSelected: (_) =>
                      setState(() => _filter = FilterTugas.selesai),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: tugasTersaring.isEmpty
                ? const Center(
                    child: Text('Belum ada tugas pada kategori ini.'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: tugasTersaring.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final tugas = tugasTersaring[index];
                      return ListTile(
                        leading: Checkbox(
                          value: tugas.selesai,
                          // read dipakai di callback agar tidak memicu rebuild tombol.
                          onChanged: (_) => context
                              .read<TugasProvider>()
                              .tandaiSelesai(tugas.id),
                        ),
                        title: Text(
                          tugas.judul,
                          style: TextStyle(
                            decoration: tugas.selesai
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        subtitle: Text(
                          '${tugas.mataKuliah} • Tenggat: ${_formatTanggal(tugas.tenggat)}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Hapus tugas',
                          onPressed: () =>
                              context.read<TugasProvider>().hapus(tugas.id),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/tambah'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Tugas'),
      ),
    );
  }
}
