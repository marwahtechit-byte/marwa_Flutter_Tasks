import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../services/auth_service.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';
import '../shell/admin_shell.dart';

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State<AdminLoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();

  bool loading = false;
  bool hasAccount = true;

  @override
  void initState() {
    super.initState();
    checkAccount();
  }

  Future<void> checkAccount() async {
    final result = await AuthService.hasAdminAccount();

    if (!mounted) return;

    setState(() {
      hasAccount = result;
    });
  }

  Future<void> login() async {
    if (username.text.trim().isEmpty || password.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل اسم المستخدم وكلمة المرور')),
      );
      return;
    }

    setState(() => loading = true);

    final ok = await AuthService.loginOrCreate(
      username: username.text.trim(),
      password: password.text.trim(),
    );

    if (!mounted) return;

    setState(() => loading = false);

    if (ok) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminShell()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اسم المستخدم أو كلمة المرور غير صحيحة')),
      );
    }
  }

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Text(
                    'LuxeStep',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    hasAccount ? 'دخول الأدمن' : 'إعداد حساب الأدمن',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    hasAccount
                        ? 'أدخل بياناتك للوصول للوحة الإدارة'
                        : 'أدخل اسم المستخدم وكلمة المرور لأول مرة',
                    style: const TextStyle(color: AppColors.muted),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  AppTextField(
                    label: 'اسم المستخدم',
                    hint: 'admin',
                    controller: username,
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: 'كلمة المرور',
                    hint: '********',
                    controller: password,
                    icon: Icons.lock_outline,
                    obscure: true,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    text: loading
                        ? 'جاري المعالجة...'
                        : hasAccount
                        ? 'دخول'
                        : 'حفظ والدخول',
                    onPressed: loading ? null : login,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}