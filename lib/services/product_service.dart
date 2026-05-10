import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart' as fp;
import 'package:uuid/uuid.dart';

import '../models/product.dart';
import 'local_product_service.dart';

class ProductService {
  static final _db = FirebaseFirestore.instance;

  static Stream<List<Product>> productsStream() async* {
    final localProducts = await LocalProductService.getProducts();
    yield localProducts;

    await syncUnsyncedProducts();

    yield* _db.collection('products').snapshots().asyncMap((snapshot) async {
      final firebaseProducts = snapshot.docs.map((doc) {
        return Product.fromJson(doc.id, doc.data());
      }).toList();

      for (final product in firebaseProducts) {
        await LocalProductService.saveProduct(product, synced: true);
      }

      return LocalProductService.getProducts();
    });
  }

  static Future<void> addProduct(Product product) async {
    await LocalProductService.saveProduct(product, synced: false);

    try {
      await _db.collection('products').doc(product.id).set(product.toFirebaseJson());
      await LocalProductService.markAsSynced(product.id);
    } catch (_) {
      rethrow;
    }
  }

  static Future<void> updateProduct(Product product) async {
    await LocalProductService.saveProduct(product, synced: false);

    try {
      await _db.collection('products').doc(product.id).update(product.toFirebaseJson());
      await LocalProductService.markAsSynced(product.id);
    } catch (_) {
      rethrow;
    }
  }

  static Future<void> deleteProduct(String id) async {
    await LocalProductService.deleteProduct(id);

    try {
      await _db.collection('products').doc(id).delete();
    } catch (_) {
      rethrow;
    }
  }

  static Future<void> syncUnsyncedProducts() async {
    final unsyncedProducts = await LocalProductService.getUnsyncedProducts();

    for (final product in unsyncedProducts) {
      try {
        await _db.collection('products').doc(product.id).set(product.toFirebaseJson());
        await LocalProductService.markAsSynced(product.id);
      } catch (_) {
        continue;
      }
    }
  }

  static Future<int> importProductsFromExcel() async {
    final fp.FilePickerResult? result =
    await fp.FilePicker.platform.pickFiles(
      type: fp.FileType.custom,
      allowedExtensions: ['xlsx'],
      withData: true,
    );

    if (result == null || result.files.single.bytes == null) {
      return 0;
    }

    final bytes = result.files.single.bytes!;
    final excelFile = Excel.decodeBytes(bytes);

    int importedCount = 0;

    for (final tableName in excelFile.tables.keys) {
      final sheet = excelFile.tables[tableName];
      if (sheet == null) continue;

      final rows = sheet.rows;
      if (rows.length <= 1) continue;

      for (int i = 1; i < rows.length; i++) {
        final row = rows[i];

        String cell(int index) {
          if (index >= row.length) return '';
          return row[index]?.value?.toString().trim() ?? '';
        }

        final name = cell(0);
        final brand = cell(1);
        final category = cell(2);
        final description = cell(3);
        final price = double.tryParse(cell(4)) ?? 0;
        final discount = int.tryParse(cell(5)) ?? 0;
        final rating = int.tryParse(cell(6)) ?? 0;
        final imageUrl = cell(7);

        if (name.isEmpty || brand.isEmpty || price <= 0) continue;

        final product = Product(
          id: const Uuid().v4(),
          name: name,
          brand: brand,
          category: category.isEmpty ? 'رجالي' : category,
          description: description,
          price: price,
          discount: discount,
          rating: rating,
          imageUrl: imageUrl,
          createdAt: DateTime.now(),
        );

        await addProduct(product);
        importedCount++;
      }
    }

    return importedCount;
  }
}