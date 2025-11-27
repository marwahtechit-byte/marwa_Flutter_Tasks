import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'home_screen.dart';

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

  void _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();

    // قيمة افتراضية 'false' في حال لم يكن هناك شيء محفوظ
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final username = prefs.getString('username') ?? 'مستخدم';

    // تأخير صغير لعرض السلاش سكرين
    await Future.delayed(const Duration(seconds: 3));

    // تحديد الشاشة التالية
    Widget nextScreen;
    if (isLoggedIn) {
      nextScreen = HomeScreen(username: username);
    } else {
      nextScreen = const LoginScreen();
    }

    // الانتقال للشاشة المحددة وحذف شاشة البداية من المكدس
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => nextScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              Icons.lock_open_rounded,
              size: 100,
              color: Colors.indigo,
            ),
            SizedBox(height: 20),
            // أيقونة التحميل
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
            ),
            SizedBox(height: 10),
            Text(
              'جارٍ التحقق من الجلسة...',
              style: TextStyle(fontSize: 18, color: Colors.indigo),
            ),
          ],
        ),
      ),
    );
  }
}