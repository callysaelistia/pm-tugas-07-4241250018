import 'package:flutter/foundation.dart';
import '../models/tugas_kuliah.dart';

class TugasProvider extends ChangeNotifier {
  final List<TugasKuliah> _daftarTugas = [
    TugasKuliah(
      id: '1',
      judul: 'Tugas Rutin 7: State Management',
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime.now().add(const Duration(days: 5)),
    ),
    TugasKuliah(
      id: '2',
      judul: 'Laporan Praktikum VirtualBox & Hydra',
      mataKuliah: 'Keamanan Data dan Jaringan',
      tenggat: DateTime.now().subtract(const Duration(days: 1)),
      selesai: true,
    ),
  ];

  List<TugasKuliah> get semuaTugas => List.unmodifiable(_daftarTugas);

  int get totalTugas => _daftarTugas.length;
  int get jumlahSelesai => _daftarTugas.where((t) => t.selesai).length;
  int get jumlahAktif => _daftarTugas.where((t) => !t.selesai).length;
  double get persentaseSelesai =>
      totalTugas == 0 ? 0.0 : (jumlahSelesai / totalTugas) * 100;

  void tambahTugas(String judul, String mataKuliah, DateTime tenggat) {
    final tugasBaru = TugasKuliah(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      judul: judul,
      mataKuliah: mataKuliah,
      tenggat: tenggat,
    );
    _daftarTugas.add(tugasBaru);
    notifyListeners();
  }

  void toggleSelesai(String id) {
    final index = _daftarTugas.indexWhere((t) => t.id == id);
    if (index != -1) {
      _daftarTugas[index].selesai = !_daftarTugas[index].selesai;
      notifyListeners();
    }
  }

  void hapusTugas(String id) {
    _daftarTugas.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}