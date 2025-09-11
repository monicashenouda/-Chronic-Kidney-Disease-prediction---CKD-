import 'package:flutter/material.dart';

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
      _locale = _locale.languageCode == 'ar' ? const Locale('en') : const Locale('ar');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      home: HomePage(
        locale: _locale,
        onToggleLanguage: _toggleLanguage,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final Locale locale;
  final VoidCallback onToggleLanguage;

  const HomePage({super.key, required this.locale, required this.onToggleLanguage});

  @override
  Widget build(BuildContext context) {
    bool isArabic = locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFE6F7F9),
      appBar: AppBar(
        backgroundColor: Colors.teal.shade800,
        title: Text(
          isArabic ? 'Kidney Care' : 'Kidney Care',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: onToggleLanguage,
            icon: const Icon(Icons.language),
            tooltip: 'Change Language',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            Text(
              isArabic ? 'أهلاً بك 👋' : 'Welcome 👋',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal.shade800,
              ),
            ),

            const SizedBox(height: 10),
            Text(
              isArabic
                  ? 'صحتك تهمنا، خلينا نبدأ رحلة التنبؤ والوقاية مع بعض'
                  : 'Your health matters, let’s start the prediction and prevention journey together.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Color(0xFF028090)),
            ),

            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(Icons.health_and_safety, size: 50, color: Colors.teal),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00A896),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {},
              child: Text(
                isArabic ? 'ابدأ الفحص ✅' : 'Start Check ✅',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  InfoCard(
                    icon: Icons.water_drop,
                    text: isArabic ? 'اشرب مياه كافية' : 'Drink enough water',
                  ),
                  const SizedBox(height: 15),
                  InfoCard(
                    icon: Icons.apple,
                    text: isArabic ? 'حافظ على غذاء صحي' : 'Maintain a healthy diet',
                  ),
                  const SizedBox(height: 15),
                  InfoCard(
                    icon: Icons.directions_run,
                    text: isArabic ? 'مارس رياضة خفيفة' : 'Do light exercise',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.teal.shade800,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: isArabic ? 'الرئيسية' : 'Home',
          ),
          BottomNavigationBarItem(
            icon: const Icon( Icons.person_add),
            label: isArabic ? 'انشاء حساب' : 'Create Account ',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.login),
            label: isArabic ? 'تسجيل دخول' : 'Login',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: isArabic ? 'الإعدادات' : 'Settings',
          ),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoCard({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Icon(icon, size: 28, color: Colors.teal),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF05668D),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}