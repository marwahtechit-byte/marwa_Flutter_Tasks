import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../models/product.dart';
import '../../services/product_service.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/primary_button.dart';
import 'product_form_page.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  void openForm(BuildContext context, {Product? product}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormPage(product: product),
      ),
    );
  }

  Future<void> importExcel(BuildContext context) async {
    final count = await ProductService.importProductsFromExcel();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم استيراد $count منتج من Excel')),
    );
  }

  Future<void> deleteProduct(BuildContext context, String id) async {
    await ProductService.deleteProduct(id);

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حذف المنتج')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Product>>(
      stream: ProductService.productsStream(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text('خطأ في جلب المنتجات: ${snapshot.error}'),
            ),
          );
        }
        final products = snapshot.data ?? [];

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'المنتجات',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'إدارة المنتجات وتعديل بياناتها',
              style: TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    text: 'منتج جديد',
                    icon: Icons.add,
                    onPressed: () => openForm(context),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => importExcel(context),
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Excel'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(54),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            if (snapshot.connectionState == ConnectionState.waiting)
              const Center(child: CircularProgressIndicator())
            else if (products.isEmpty)
              const EmptyState(text: 'لا توجد منتجات حتى الآن')
            else
              ...products.map(
                    (product) => _ProductTile(
                  product: product,
                  onEdit: () => openForm(context, product: product),
                  onDelete: () => deleteProduct(context, product.id),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ProductTile({
    required this.product,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final hasDiscount = product.discount > 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: product.imageUrl.isEmpty
                ? Container(
              width: 86,
              height: 86,
              color: AppColors.bg,
              child: const Icon(Icons.image_outlined),
            )
                : Image.network(
              product.imageUrl,
              width: 86,
              height: 86,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  width: 86,
                  height: 86,
                  color: AppColors.bg,
                  child: const Icon(Icons.broken_image_outlined),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${product.brand} · ${product.category}',
                  style: const TextStyle(color: AppColors.muted),
                ),
                const SizedBox(height: 6),
                if (product.description.isNotEmpty)
                  Text(
                    product.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.muted),
                  ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      '${product.price.toStringAsFixed(0)} ر.ي',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    if (hasDiscount) ...[
                      const SizedBox(width: 8),
                      Text(
                        'خصم ${product.discount}%',
                        style: const TextStyle(
                          color: AppColors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, color: AppColors.red),
          ),
        ],
      ),
    );
  }
}