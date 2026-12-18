import 'package:material_ui/material_ui.dart';


import 'screens/owner_login_screen.dart';
import 'screens/nozzle_reading_screen.dart';

// One shared database for the entire application.


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Schedulify',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1746A2)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const OwnerLoginScreen(),
        '/nozzle-reading': (context) =>
            const NozzleReadingScreen(msNozzleCount: 4, hsdNozzleCount: 4),
      },
    );
  }
}
