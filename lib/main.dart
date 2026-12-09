import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'providers/tugas_provider.dart';
import 'screens/daftar_tugas_screen.dart';
import 'screens/shell_screen.dart';
import 'screens/statistik_screen.dart';
import 'screens/tambah_tugas_screen.dart';

final _router = GoRouter(
  initialLocation: '/daftar',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          ShellScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/daftar',
              builder: (context, state) => const DaftarTugasScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistik',
              builder: (context, state) => const StatistikScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/tambah',
      builder: (context, state) => const TambahTugasScreen(),
    ),
  ],
);

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TugasProvider(),
      child: const PlannerTugasApp(),
    ),
  );
}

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