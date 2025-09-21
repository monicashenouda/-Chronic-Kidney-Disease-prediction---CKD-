import 'package:flutter/material.dart';
import 'home_page.dart';
import 'login_screen.dart';
import 'create_account_screen.dart';

void main() {
  runApp(const KidneyCareApp());
}

class KidneyCareApp extends StatefulWidget {
  const KidneyCareApp({super.key});

  @override
  State<KidneyCareApp> createState() => _KidneyCareAppState();
}

class _KidneyCareAppState extends State<KidneyCareApp> {
  Locale _locale = const Locale('ar');

  void _toggleLanguage() {
    setState(() {
      _locale = _locale.languageCode == 'ar'
          ? const Locale('en')
          : const Locale('ar');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      initialRoute: '/login', // 👈 أول صفحة تظهر هي Login
      routes: {
        '/home': (context) =>
            HomePage(locale: _locale, onToggleLanguage: _toggleLanguage),
        '/login': (context) =>
            LoginScreen(locale: _locale, onToggleLanguage: _toggleLanguage),
        '/create': (context) =>
            CreateAccountScreen(locale: _locale, onToggleLanguage: _toggleLanguage),
      },
    );
  }
}
