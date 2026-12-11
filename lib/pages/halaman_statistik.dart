import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';

/// Halaman statistik penyelesaian tugas kuliah.
/// Otomatis dibangun ulang setiap kali data di [TugasProvider] berubah.
class HalamanStatistik extends StatelessWidget {
  const HalamanStatistik({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TugasProvider>();
    final total = provider.totalTugas;
    final selesai = provider.jumlahSelesai;
    final aktif = provider.jumlahAktif;
    final persentase = provider.persentaseSelesai;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistik Tugas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progres Penyelesaian',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: persentase / 100.0,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${persentase.toStringAsFixed(1)}% selesai ($selesai dari $total tugas)',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _KartuRingkasan(
                  label: 'Total Tugas',
                  nilai: '$total',
                  ikon: Icons.assignment_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KartuRingkasan(
                  label: 'Aktif',
                  nilai: '$aktif',
                  ikon: Icons.pending_actions_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KartuRingkasan(
                  label: 'Selesai',
                  nilai: '$selesai',
                  ikon: Icons.check_circle_outline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KartuRingkasan extends StatelessWidget {
  const _KartuRingkasan({
    required this.label,
    required this.nilai,
    required this.ikon,
  });

  final String label;
  final String nilai;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Column(
          children: [
            Icon(ikon, size: 28),
            const SizedBox(height: 8),
            Text(
              nilai,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
