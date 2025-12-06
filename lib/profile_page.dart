import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  final String username;

  const ProfilePage({required this.username, super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _ordersCount = 3;
  int _favoritesCount = 5;
  int _points = 1200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // بطاقة المستخدم
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.indigo,
                      radius: 40,
                      child: Text(
                        widget.username[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.username,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'عضو منذ ${DateTime.now().month}/2025',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem('الطلبات', _ordersCount.toString()),
                        _buildStatItem('كوبونات', _favoritesCount.toString()),
                        _buildStatItem('النقاط', _points.toString()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // القائمة
            Card(
              child: Column(
                children: [
                  _buildListTile(
                    icon: Icons.shopping_bag,
                    title: 'طلباتي',
                    subtitle: 'تتبع طلباتك السابقة',
                    onTap: () {},
                  ),
                  _buildListTile(
                    icon: Icons.favorite,
                    title: 'قائمة الرغبات',
                    subtitle: 'المنتجات المفضلة لديك',
                    onTap: () {},
                  ),
                  _buildListTile(
                    icon: Icons.location_on,
                    title: 'العناوين',
                    subtitle: 'إدارة عناوين الشحن',
                    onTap: () {},
                  ),
                  _buildListTile(
                    icon: Icons.credit_card,
                    title: 'طرق الدفع',
                    subtitle: 'البطاقات المحفوظة',
                    onTap: () {},
                  ),
                  _buildListTile(
                    icon: Icons.notifications,
                    title: 'الإشعارات',
                    subtitle: 'إدارة الإشعارات',
                    onTap: () {},
                  ),
                  _buildListTile(
                    icon: Icons.security,
                    title: 'الخصوصية',
                    subtitle: 'إعدادات الخصوصية',
                    onTap: () {},
                  ),
                  _buildListTile(
                    icon: Icons.help,
                    title: 'المساعدة',
                    subtitle: 'الأسئلة الشائعة والدعم',
                    onTap: () {},
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.indigo),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}