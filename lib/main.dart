// lib/main.dart
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'routes.dart';

Future<void> main() async {
  // Wajib ada ini kalau ada proses async sebelum runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi koneksi global ke Supabase cloud
  await Supabase.initialize(
    url: 'https://xbklxagpviprvivrecrk.supabase.co',
    anonKey: 'sb_publishable_D7Z94MKFbVLbpZzOK68E0A_pybJKvZP',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jejak KAI',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: AppRoutes.routes,
    );
  }
}
