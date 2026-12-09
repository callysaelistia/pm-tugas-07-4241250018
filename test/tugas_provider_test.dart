import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_07_4241250018/providers/tugas_provider.dart';

void main() {
  group('TugasProvider Unit Tests', () {
    test('1. Menambah tugas baru memperbarui total dan jumlah aktif', () {
      final provider = TugasProvider();
      final totalAwal = provider.totalTugas;

      provider.tambahTugas(
        'UAS Mobile',
        'Pemrograman Mobile',
        DateTime(2026, 12, 15),
      );

      expect(provider.totalTugas, totalAwal + 1);
      expect(provider.semuaTugas.last.judul, 'UAS Mobile');
      expect(provider.semuaTugas.last.selesai, false);
    });

    test('2. Menandai tugas selesai memperbarui statistik dan persentase', () {
      final provider = TugasProvider();
      final tugasAktif = provider.semuaTugas.firstWhere((t) => !t.selesai);
      final selesaiAwal = provider.jumlahSelesai;

      provider.toggleSelesai(tugasAktif.id);

      expect(tugasAktif.selesai, true);
      expect(provider.jumlahSelesai, selesaiAwal + 1);
      expect(provider.persentaseSelesai, 100.0);
    });

    test('3. Menghapus tugas mengurangi total daftar tugas', () {
      final provider = TugasProvider();
      final idTarget = provider.semuaTugas.first.id;
      final totalAwal = provider.totalTugas;

      provider.hapusTugas(idTarget);

      expect(provider.totalTugas, totalAwal - 1);
      expect(provider.semuaTugas.any((t) => t.id == idTarget), false);
    });
  });
}