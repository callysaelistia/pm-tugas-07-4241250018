import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/tugas_provider.dart';

class TambahTugasScreen extends StatefulWidget {
  const TambahTugasScreen({super.key});

  @override
  State<TambahTugasScreen> createState() => _TambahTugasScreenState();
}

class _TambahTugasScreenState extends State<TambahTugasScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulController;
  late final TextEditingController _matkulController;
  DateTime _tenggatDipilih = DateTime.now().add(const Duration(days: 3));

  @override
  void initState() {
    super.initState();
    _judulController = TextEditingController();
    _matkulController = TextEditingController();
  }

  @override
  void dispose() {
    _judulController.dispose();
    _matkulController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tenggatDipilih,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (!mounted) return;
    if (hasil != null) {
      setState(() => _tenggatDipilih = hasil);
    }
  }

  void _simpanTugas() {
    if (_formKey.currentState!.validate()) {
      context.read<TugasProvider>().tambahTugas(
            _judulController.text.trim(),
            _matkulController.text.trim(),
            _tenggatDipilih,
          );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final teksTanggal =
        '${_tenggatDipilih.day.toString().padLeft(2, '0')}/${_tenggatDipilih.month.toString().padLeft(2, '0')}/${_tenggatDipilih.year}';

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas Baru')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => val == null || val.trim().isEmpty
                    ? 'Judul wajib diisi'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _matkulController,
                decoration: const InputDecoration(
                  labelText: 'Mata Kuliah',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => val == null || val.trim().isEmpty
                    ? 'Mata kuliah wajib diisi'
                    : null,
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _pilihTanggal,
                icon: const Icon(Icons.calendar_today),
                label: Text('Tenggat: $teksTanggal'),
              ),
              const Spacer(),
              FilledButton(
                onPressed: _simpanTugas,
                child: const Text('Simpan Tugas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}