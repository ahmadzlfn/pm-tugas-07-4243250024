import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/tugas_kuliah.dart';
import '../providers/tugas_provider.dart';

/// Halaman formulir untuk menambahkan tugas kuliah baru.
/// Mengelola [TextEditingController] sesuai lifecycle [initState] dan [dispose].
class HalamanTambahTugas extends StatefulWidget {
  const HalamanTambahTugas({super.key});

  @override
  State<HalamanTambahTugas> createState() => _HalamanTambahTugasState();
}

class _HalamanTambahTugasState extends State<HalamanTambahTugas> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulController;
  late final TextEditingController _mataKuliahController;
  DateTime _tenggat = DateTime.now().add(const Duration(days: 3));

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller sekali saat objek State pertama kali dibuat.
    _judulController = TextEditingController();
    _mataKuliahController = TextEditingController();
  }

  @override
  void dispose() {
    // Wajib membersihkan controller agar tidak terjadi memory leak.
    _judulController.dispose();
    _mataKuliahController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tenggat,
      firstDate: DateTime(sekarang.year - 1),
      lastDate: DateTime(sekarang.year + 5),
    );
    if (!mounted || hasil == null) return;
    setState(() => _tenggat = hasil);
  }

  void _simpanTugas() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final tugasBaru = TugasKuliah(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: _judulController.text.trim(),
      mataKuliah: _mataKuliahController.text.trim(),
      tenggat: _tenggat,
    );

    // Menggunakan context.read di dalam callback karena tidak perlu listen.
    context.read<TugasProvider>().tambah(tugasBaru);
    context.pop();
  }

  String _formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    return '$hari/$bulan/${tanggal.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas Kuliah'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: 'Judul Tugas',
                hintText: 'Contoh: Tugas Rutin 7 State Management',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (nilai) {
                if (nilai == null || nilai.trim().isEmpty) {
                  return 'Judul tugas wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _mataKuliahController,
              decoration: const InputDecoration(
                labelText: 'Mata Kuliah',
                hintText: 'Contoh: Pemrograman Mobile',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              validator: (nilai) {
                if (nilai == null || nilai.trim().isEmpty) {
                  return 'Nama mata kuliah wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Theme.of(context).colorScheme.outline),
              ),
              leading: const Icon(Icons.calendar_today_outlined),
              title: const Text('Tenggat Pengumpulan'),
              subtitle: Text(_formatTanggal(_tenggat)),
              trailing: TextButton(
                onPressed: _pilihTanggal,
                child: const Text('Ubah'),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _simpanTugas,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Simpan Tugas'),
            ),
          ],
        ),
      ),
    );
  }
}
