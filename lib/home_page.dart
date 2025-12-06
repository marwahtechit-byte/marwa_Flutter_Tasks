import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'categories_page.dart';
import 'favorites_page.dart';
import 'profile_page.dart';

class HomeScreen extends StatefulWidget {
  final String username;// اسم المستخدم اللي مررناه من صفحة تسجيل الدخول

  const HomeScreen({required this.username, super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(username: widget.username),
      const CategoriesPage(),
      const FavoritesPage(),
      ProfilePage(username: widget.username),
    ];
  }
  // في حال سجل خروج المستخدم
  void _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();//نحصل على نسخة من قاعدة البيانات المحلية
    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('username');

    Navigator.of(context).pushNamedAndRemoveUntil(
      '/signup',
          (Route<dynamic> route) => false,// ونحذف جميع الصفحات السابقة
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('متجر العطور',),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.indigo,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Text(
                      widget.username[0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${widget.username} مرحباً ',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('الرئيسية'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 0;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text('التصنيفات'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 1;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('المفضلة'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 2;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('الملف الشخصي'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 3;
                });
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('تسجيل الخروج', style: TextStyle(color: Colors.red)),
              onTap: () => _logout(context),
            ),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'التصنيفات'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'المفضلة'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الملف'),
        ],
      ),
    );
  }
}

// صفحة الرئيسية
class HomePage extends StatefulWidget {
  final String username;

  const HomePage({required this.username, super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // قائمة محلية لتتبع حالة اللايكات في واجهة HomePage
  List<int> localFavoriteState = [];

  @override
  void initState() {
    super.initState();
    // تهيئة الحالة المحلية بناءً على المفضلة المشتركة
    _syncLocalState();
  }

  void _syncLocalState() {
    // مزامنة الحالة المحلية مع المفضلة المشتركة
    // هذا لإظهار القلب الأحمر/الرمادي بشكل صحيح
    setState(() {
      localFavoriteState.clear();
      // سنضيف هذا لاحقاً
    });
  }

  void _toggleFavorite(Map<String, dynamic> product) {
    setState(() {
      // تحديث الحالة المحلية
      if (localFavoriteState.contains(product['id'])) {
        localFavoriteState.remove(product['id']);
      } else {
        localFavoriteState.add(product['id']);
      }

      // تحديث المفضلة المشتركة
      GlobalFavorites.toggleFavorite(product);
    });
  }

  @override
  Widget build(BuildContext context) {
    // الحصول على أبعاد الشاشة لتحديد الأحجام
    final screenWidth = MediaQuery.of(context).size.width;//MediaQuery: يحصل على معلومات الشاشة
    final screenHeight = MediaQuery.of(context).size.height;

    // حساب أحجام متجاوبة مع الشاشة
    final productImageHeight = screenHeight * 0.18;
    final categoryIconSize = screenWidth * 0.1;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.indigo[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.waving_hand, color: Colors.indigo),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    ' ! ${widget.username}  مرحباً',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // شريط البحث
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'ابحث عن عطرك المفضل...',
                  border: InputBorder.none,
                  icon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.filter_list),
                    onPressed: () {},
                  ),
                ),
              ),
            ),
          ),

          // الأقسام
          const Text(
            'الأقسام',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 110, // ارتفاع ثابت مناسب
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                SizedBox(width: 5), // مسافة من اليسار
                _buildCategoryItem('رجالي', Icons.man, Colors.blue, categoryIconSize),
                const SizedBox(width: 15),
                _buildCategoryItem('نسائي', Icons.woman, Colors.pink, categoryIconSize),
                const SizedBox(width: 15),
                _buildCategoryItem('أطفال', Icons.child_care, Colors.purple, categoryIconSize),
                const SizedBox(width: 15),
                _buildCategoryItem('صيفي', Icons.wb_sunny, Colors.orange, categoryIconSize),
                const SizedBox(width: 15),
                _buildCategoryItem('جديد', Icons.new_releases, Colors.green, categoryIconSize),
                SizedBox(width: 5),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // العروض الخاصة
          const Text(
            'العروض الخاصة',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Container(
            height: screenHeight * 0.18, // 18% من ارتفاع الشاشة
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 25),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.purple],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'خصم 20% على جميع العطور الصيفية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),

          // أفضل المنتجات
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'أفضل المنتجات',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('عرض الكل'),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // المنتجات
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.82, // نسبة أفضل للشاشات الصغيرة
            children: [
              _buildProductItem(
                'عطر أرماني رجالي',
                '180 ر.س',
                'images/imagess.jpg',
                1,
                productImageHeight,
              ),
              _buildProductItem(
                'عطر شانيل نسائي',
                '250 ر.س',
                'images/mulhouse-france-november-closeup-amor-amor-perfume-cacharel-brand-red-bottle-white-background-mulhouse-france-164523022.webp',
                2,
                productImageHeight,
              ),
              _buildProductItem(
                'عطر ديربي أطفال',
                '150 ر.س',
                'images/1e75f28c-831e-466f-9a82-173e8df01d31-thumbnail-1000x1000-70.jpg',
                3,
                productImageHeight,
              ),
              _buildProductItem(
                'عطر صيفي مميز',
                '200 ر.س',
                'images/i202310091023522460471.webp',
                4,
                productImageHeight,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String title, IconData icon, Color color, double iconSize) {
    return Container(
      width: 85,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            radius: iconSize * 0.35, // حجم متجاوب
            child: Icon(icon, color: color, size: iconSize * 0.35),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildProductItem(String name, String price, String imagePath, int productId, double imageHeight) {
    bool isFavorite = GlobalFavorites.isFavorite(productId);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج - ارتفاع متجاوب
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Stack(
              children: [
                Container(
                  height: 120, // ارتفاع متجاوب
                  width: 350,
                  color: Colors.grey[200],
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(Icons.photo, size: 40, color: Colors.grey),
                        ),
                      );
                    },
                  ),
                ),

                // زر المفضلة
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.grey[600],
                        size: 22,
                      ),
                      onPressed: () {
                        Map<String, dynamic> product = {
                          'id': productId,
                          'name': name,
                          'price': price,
                          'image': imagePath,
                          'rating': 4.5,
                        };
                        _toggleFavorite(product);
                      },
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // معلومات المنتج
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      color: Colors.indigo,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber[500], size: 16),
                      const SizedBox(width: 4),
                      const Text('4.5', style: TextStyle(fontSize: 14)),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart, size: 18, color: Colors.indigo),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}