import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  final Locale locale;
  final VoidCallback onToggleLanguage;

  const LoginScreen({super.key, required this.locale, required this.onToggleLanguage});

  @override
  Widget build(BuildContext context) {
    bool isArabic = locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFE6F7F9),
      appBar: AppBar(
        backgroundColor: Colors.teal.shade800,
        title: Text(isArabic ? 'تسجيل الدخول' : 'Login'),
        actions: [
          IconButton(
            onPressed: onToggleLanguage,
            icon: const Icon(Icons.language),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: isArabic ? 'البريد الإلكتروني' : 'Email',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: isArabic ? 'كلمة المرور' : 'Password',
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: Text(
                isArabic ? 'تسجيل الدخول' : 'Login',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 15),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/create');
              },
              child: Text(isArabic ? 'ما عندكش حساب؟ انشاء حساب' : 'Don’t have an account? Create one'),
            ),
          ],
        ),
      ),
    );
  }
}
