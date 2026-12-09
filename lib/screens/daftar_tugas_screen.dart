import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/tugas_provider.dart';

enum FilterTugas { semua, aktif, selesai }

class DaftarTugasScreen extends StatefulWidget {
  const DaftarTugasScreen({super.key});

  @override
  State<DaftarTugasScreen> createState() => _DaftarTugasScreenState();
}

class _DaftarTugasScreenState extends State<DaftarTugasScreen> {
  FilterTugas _filterAktif = FilterTugas.semua;

  String _formatTanggal(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TugasProvider>();
    final semua = provider.semuaTugas;

    final daftarTersaring = semua.where((tugas) {
      if (_filterAktif == FilterTugas.aktif) return !tugas.selesai;
      if (_filterAktif == FilterTugas.selesai) return tugas.selesai;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Planner Tugas Kuliah')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Semua'),
                  selected: _filterAktif == FilterTugas.semua,
                  onSelected: (_) =>
                      setState(() => _filterAktif = FilterTugas.semua),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Aktif'),
                  selected: _filterAktif == FilterTugas.aktif,
                  onSelected: (_) =>
                      setState(() => _filterAktif = FilterTugas.aktif),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Selesai'),
                  selected: _filterAktif == FilterTugas.selesai,
                  onSelected: (_) =>
                      setState(() => _filterAktif = FilterTugas.selesai),
                ),
              ],
            ),
          ),
          Expanded(
            child: daftarTersaring.isEmpty
                ? const Center(child: Text('Tidak ada tugas pada kategori ini.'))
                : ListView.builder(
                    itemCount: daftarTersaring.length,
                    itemBuilder: (context, index) {
                      final tugas = daftarTersaring[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        child: ListTile(
                          leading: Checkbox(
                            value: tugas.selesai,
                            onChanged: (_) => context
                                .read<TugasProvider>()
                                .toggleSelesai(tugas.id),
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
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.red),
                            onPressed: () => context
                                .read<TugasProvider>()
                                .hapusTugas(tugas.id),
                          ),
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