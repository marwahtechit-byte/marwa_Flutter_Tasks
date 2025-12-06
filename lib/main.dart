import 'package:flutter/material.dart';
import 'login_page.dart';
import 'home_page.dart';
import 'splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'متجر بيع العطور',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Cairo',
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) {
          // يجب أن يتم تمرير username من صفحة تسجيل الدخول
          final args = ModalRoute.of(context)!.settings.arguments;
          final username = args is String ? args : 'مستخدم';
          return HomeScreen(username: username);
        },
      },
      debugShowCheckedModeBanner: false,
    );
  }
}