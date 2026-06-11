import 'package:flutter/material.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/auth/presentation/register_page.dart';
import 'features/penumpang/dashboard/presentation/home_penumpang_page.dart';
import 'features/petugas/dashboard/presentation/home_petugas_page.dart';
import 'features/penumpang/dashboard/presentation/main_layout_penumpang.dart'; // Import layout utama penumpang
import 'features/petugas/dashboard/presentation/main_layout_petugas.dart';
import 'features/profile/presentation/profile_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/login': (context) => const LoginPage(),
    '/register': (context) => const RegisterPage(),
    '/home_penumpang': (context) => const MainLayoutPenumpang(),
    // '/home_petugas': (context) => const MainLayoutPetugas(),
    '/profile': (context) => const ProfilePage(),
  };
}
