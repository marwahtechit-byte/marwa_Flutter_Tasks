import 'package:flutter/material.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  // قائمة المنتجات المفضلة من القائمة المشتركة
  List<Map<String, dynamic>> get favoriteProducts {
    return GlobalFavorites.favoriteProducts;
  }

  void _removeFromFavorites(int productId) {
    setState(() {
      GlobalFavorites.removeFromFavorites(productId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تمت إزالة المنتج من المفضلة'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _moveToCart(int productId) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تمت إضافة المنتج إلى السلة'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المفضلة'),
        actions: [
          if (favoriteProducts.isNotEmpty)
            IconButton( //يظهر زر "حذف الكل" فقط إذا كان هناك منتجات
              icon: const Icon(Icons.delete_sweep),
              onPressed: () {
                setState(() {
                  GlobalFavorites.clearAll();
                });
              },
              tooltip: 'حذف الكل',// نص صغير يظهر عند التمرير فوق الأيقونة
            ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refresh,
            tooltip: 'تحديث',
          ),
        ],
      ),
      body: favoriteProducts.isEmpty?
          const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 80,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'لا توجد منتجات في المفضلة',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'اضغط على ♥ لإضافة منتجات للمفضلة',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favoriteProducts.length,
        itemBuilder: (context, index) {
          final product = favoriteProducts[index];
          return _buildFavoriteItem(product);
        },
      ),
    );
  }

  Widget _buildFavoriteItem(Map<String, dynamic> product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // صورة المنتج
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(
                product['image'] ?? 'images/default.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {//إذا فشل تحميل الصورة، يعرض أيقونة
                  return const Icon(Icons.photo, size: 40, color: Colors.grey);
                },
              ),
            ),
            const SizedBox(width: 12),

            // معلومات المنتج
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['price'],
                    style: const TextStyle(
                      color: Colors.indigo,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber[400], size: 16),
                      Text('${product['rating'] ?? 4.5}'),
                    ],
                  ),
                ],
              ),
            ),

            // الأزرار
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () => _removeFromFavorites(product['id']),
                ),
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () => _moveToCart(product['id']),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// تعريف GlobalFavorites في نفس الملف لتجنب إنشاء ملفات جديدة
class GlobalFavorites {
  // قائمة مشتركة للمنتجات المفضلة
  static List<Map<String, dynamic>> favoriteProducts = [];

  // دالة لإضافة منتج للمفضلة
  static void addToFavorites(Map<String, dynamic> product) {
    if (!favoriteProducts.any((p) => p['id'] == product['id'])) {
      favoriteProducts.add(product);
    }
  }

  // دالة لإزالة منتج من المفضلة
  static void removeFromFavorites(int productId) {
    favoriteProducts.removeWhere((product) => product['id'] == productId);
  }

  // دالة للتحقق إذا كان المنتج مفضلاً
  static bool isFavorite(int productId) {
    return favoriteProducts.any((product) => product['id'] == productId);
  }

  // دالة للتبديل بين إضافة وإزالة المفضلة
  static void toggleFavorite(Map<String, dynamic> product) {
    if (isFavorite(product['id'])) {
      removeFromFavorites(product['id']);
    } else {
      addToFavorites(product);
    }
  }

  // دالة لحذف جميع المفضلة
  static void clearAll() {
    favoriteProducts.clear();
  }
}