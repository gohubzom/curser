import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui/login_page.dart';

void main() {
  runApp(const LiquidLoginApp());
}

class LiquidLoginApp extends StatelessWidget {
  const LiquidLoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData baseDark = ThemeData(brightness: Brightness.dark);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Liquid Login',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: const Color(0xFF00C2A8),
        ),
        textTheme: GoogleFonts.cairoTextTheme(baseDark.textTheme),
        scaffoldBackgroundColor: const Color(0xFF0B0B0F),
      ),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('ar'), Locale('en')],
      locale: const Locale('ar'),
      home: const LoginPage(),
    );
  }
}

