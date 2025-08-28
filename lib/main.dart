import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'routes/app_router.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = createRouter();
    final theme = createTheme();
    return MaterialApp.router(
      title: '365 Handyman',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: theme,
    );
  }
}