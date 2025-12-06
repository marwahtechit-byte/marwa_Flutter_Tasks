import 'package:flutter/material.dart';

class GlobalFavorites {
  // قائمة مشتركة للمنتجات المفضلة
  static List<Map<String, dynamic>> favoriteProducts = [];

  // دالة لإضافة منتج للمفضلة
  static void addToFavorites(Map<String, dynamic> product) {
    if (!favoriteProducts.any((p) => p['id'] == product['id'])) {//ل يوجد اي منتج له نفي الاي دي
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