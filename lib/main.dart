import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'models/tugas_kuliah.dart';
import 'pages/halaman_daftar_tugas.dart';
import 'pages/halaman_statistik.dart';
import 'pages/halaman_tambah_tugas.dart';
import 'providers/tugas_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      // Satu instance state bersama untuk seluruh pohon widget aplikasi.
      create: (_) => TugasProvider(
        tugasAwal: [
          TugasKuliah(
            id: '1',
            judul: 'Tugas Rutin 7: State Management',
            mataKuliah: 'Pemrograman Mobile',
            tenggat: DateTime(2026, 12, 18),
          ),
          TugasKuliah(
            id: '2',
            judul: 'Resume Bab 5 Normalisasi Basis Data',
            mataKuliah: 'Sistem Basis Data',
            tenggat: DateTime(2026, 12, 15),
            selesai: true,
          ),
        ],
      ),
      child: const PlannerTugasApp(),
    ),
  );
}

final _router = GoRouter(
  initialLocation: '/daftar',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return KerangkaNavigasi(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/daftar',
              builder: (context, state) => const HalamanDaftarTugas(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistik',
              builder: (context, state) => const HalamanStatistik(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/tambah',
      builder: (context, state) => const HalamanTambahTugas(),
    ),
  ],
);

class PlannerTugasApp extends StatelessWidget {
  const PlannerTugasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Planner Tugas Kuliah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

/// Kerangka navigasi utama dengan badge jumlah tugas aktif.
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    // select memastikan KerangkaNavigasi hanya rebuild saat jumlahAktif berubah.
    final jumlahAktif = context.select((TugasProvider p) => p.jumlahAktif);

    final ikonDaftar = Badge.count(
      count: jumlahAktif,
      isLabelVisible: jumlahAktif > 0,
      child: const Icon(Icons.checklist_outlined),
    );

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: [
          NavigationDestination(
            icon: ikonDaftar,
            label: 'Daftar Tugas',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}
