import 'package:flutter/material.dart';

class Settingpage extends StatelessWidget {
  const Settingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "الإعدادات",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[900],
                ),
              ),

              const SizedBox(height: 20),

              _buildSettingItem(
                icon: Icons.notifications,
                title: "الإشعارات",
                subtitle: "تشغيل أو إيقاف الإشعارات",
                onTap: () {},
              ),

              _buildDivider(),

              _buildSettingItem(
                icon: Icons.dark_mode,
                title: "الوضع الليلي",
                subtitle: "تفعيل الوضع الداكن",
                onTap: () {},
              ),

              _buildDivider(),

              _buildSettingItem(
                icon: Icons.language,
                title: "اللغة",
                subtitle: "تغيير لغة التطبيق",
                onTap: () {},
              ),

              _buildDivider(),

              _buildSettingItem(
                icon: Icons.person,
                title: "الحساب",
                subtitle: "إدارة حسابك الشخصي",
                onTap: () {},
              ),

            ],
          ),
        ),
      ),
    );
  }

  // تصميم عنصر الإعدادات
  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Function() onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.blueGrey[700], size: 30),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 14,
          color: Colors.blueGrey[500],
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
      onTap: onTap,
    );
  }

  // فاصل بين العناصر
  Widget _buildDivider() {
    return Divider(
      thickness: 1,
      color: Colors.grey.shade300,
      height: 10,
    );
  }
}
