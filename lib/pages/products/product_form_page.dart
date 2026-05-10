import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../core/app_colors.dart';
import '../../models/product.dart';
import '../../services/product_service.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;

  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final name = TextEditingController();
  final brand = TextEditingController();
  final price = TextEditingController();
  final description = TextEditingController();
  final discount = TextEditingController();
  final rating = TextEditingController();
  final imageUrl = TextEditingController();

  String category = 'رجالي';
  bool loading = false;

  bool get isEdit => widget.product != null;

  @override
  void initState() {
    super.initState();

    final product = widget.product;
    if (product != null) {
      name.text = product.name;
      brand.text = product.brand;
      price.text = product.price.toStringAsFixed(0);
      description.text = product.description;
      discount.text = product.discount.toString();
      rating.text = product.rating.toString();
      imageUrl.text = product.imageUrl;
      category = product.category.isEmpty ? 'رجالي' : product.category;
    }
  }

  Future<void> saveProduct() async {
    if (name.text.isEmpty || brand.text.isEmpty || price.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('عبّئ اسم المنتج والماركة والسعر')),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final product = Product(
        id: widget.product?.id ?? const Uuid().v4(),
        name: name.text.trim(),
        brand: brand.text.trim(),
        category: category,
        description: description.text.trim(),
        price: double.tryParse(price.text.trim()) ?? 0,
        discount: int.tryParse(discount.text.trim()) ?? 0,
        rating: int.tryParse(rating.text.trim()) ?? 0,
        imageUrl: imageUrl.text.trim(),
        createdAt: widget.product?.createdAt ?? DateTime.now(),
      );

      if (isEdit) {
        await ProductService.updateProduct(product);
      } else {
        await ProductService.addProduct(product);
      }

      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ المنتج')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم حفظ المنتج محليًا، وسيتم رفعه عند توفر الاتصال'),
        ),
      );

      Navigator.pop(context);
    }finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final image = imageUrl.text.trim();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          title: Text(isEdit ? 'تعديل المنتج' : 'إضافة منتج'),
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(22),
              ),
              child: image.isEmpty
                  ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.image_outlined, size: 44),
                  SizedBox(height: 8),
                  Text('ضع رابط الصورة في الأسفل'),
                ],
              )
                  : ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.network(
                  image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) {
                    return const Center(
                      child: Icon(Icons.broken_image_outlined, size: 44),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 18),
            AppTextField(
              label: 'اسم المنتج',
              hint: 'Nike Air Force 1 Luxe',
              controller: name,
              icon: Icons.shopping_bag_outlined,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: 'الماركة',
              hint: 'Nike',
              controller: brand,
              icon: Icons.label_outline,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: 'السعر بالريال اليمني',
              hint: '12000',
              controller: price,
              icon: Icons.payments_outlined,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: 'رابط الصورة',
              hint: 'https://images.unsplash.com/...',
              controller: imageUrl,
              icon: Icons.image_outlined,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: 'الوصف',
              hint: 'وصف المنتج',
              controller: description,
              icon: Icons.description_outlined,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: 'الخصم',
              hint: '15',
              controller: discount,
              icon: Icons.percent,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: 'التقييم',
              hint: '3',
              controller: rating,
              icon: Icons.star_outline,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 18),
            const Text(
              'نوع المنتج',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: category,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'رجالي', child: Text('رجالي')),
                DropdownMenuItem(value: 'نسائي', child: Text('نسائي')),
                DropdownMenuItem(value: 'أطفال', child: Text('أطفال')),
              ],
              onChanged: (value) {
                if (value == null) return;
                setState(() => category = value);
              },
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              text: loading
                  ? 'جاري الحفظ...'
                  : isEdit
                  ? 'حفظ التعديل'
                  : 'إضافة المنتج',
              onPressed: loading ? null : saveProduct,
            ),
          ],
        ),
      ),
    );
  }
}