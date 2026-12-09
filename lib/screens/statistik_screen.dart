import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tugas_provider.dart';

class StatistikScreen extends StatelessWidget {
  const StatistikScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TugasProvider>();
    final total = provider.totalTugas;
    final selesai = provider.jumlahSelesai;
    final persen = provider.persentaseSelesai;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistik Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      '${persen.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text('Tingkat Penyelesaian Tugas'),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: total == 0 ? 0 : selesai / total,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(8),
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
                    judul: 'Total Tugas',
                    nilai: '$total',
                    ikon: Icons.list_alt,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _KartuRingkasan(
                    judul: 'Selesai',
                    nilai: '$selesai',
                    ikon: Icons.check_circle_outline,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KartuRingkasan extends StatelessWidget {
  final String judul;
  final String nilai;
  final IconData ikon;

  const _KartuRingkasan({
    required this.judul,
    required this.nilai,
    required this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(ikon, size: 32),
            const SizedBox(height: 8),
            Text(nilai, style: Theme.of(context).textTheme.headlineSmall),
            Text(judul),
          ],
        ),
      ),
    );
  }
}