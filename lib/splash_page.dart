import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // دالة تشيك على تسجيل الدخول
  void _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 3));//await توقف الدالة الحاليو حتى يكتمل تنفيذ الفيوتشر

    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final username = prefs.getString('username') ?? '';

    if (isLoggedIn && username.isNotEmpty) {
      // إذا كان مسجلاً، اذهب إلى HomeScreen
      Navigator.of(context).pushReplacementNamed(
        '/home',
        arguments: username,
      );
    } else {
      // إذا لم يكن مسجلاً، اذهب إلى SignUpScreen
      Navigator.of(context).pushReplacementNamed('/signup');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.spa,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            // اسم التطبيق
            const Text(
              'عطورنا',
              style: TextStyle(
                fontSize: 40,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '... انتظر قليلا',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white70,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 30),
            // مؤشر التحميل
            const CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}