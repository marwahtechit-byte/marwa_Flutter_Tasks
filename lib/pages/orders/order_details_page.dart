import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../models/customer_order.dart';
import '../../services/order_service.dart';
import '../invoices/invoice_details_page.dart';

class OrderDetailsPage extends StatelessWidget {
  final CustomerOrder order;

  const OrderDetailsPage({super.key, required this.order});

  String statusText(String status) {
    if (status == 'confirmed') return 'تم تأكيد الطلب';
    if (status == 'processing') return 'قيد التجهيز';
    if (status == 'delivered') return 'تم التسليم';
    if (status == 'cancelled') return 'ملغي';
    return 'بانتظار التأكيد';
  }

  Future<void> updateStatus(BuildContext context, String status) async {
    await OrderService.updateStatus(orderId: order.id, status: status);
    if (context.mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          title: Text('طلب ${order.id}'),
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => InvoiceDetailsPage(order: order),
                  ),
                );
              },
              icon: const Icon(Icons.receipt_long_outlined),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'بيانات الطلب',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _line('رقم الطلب', order.id),
                  _line('رقم العميل', order.userId),
                  _line('الحالة', statusText(order.status)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'المنتجات',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...order.items.map(
                        (item) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.shopping_bag_outlined),
                      title: Text(item),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _Card(
              child: _priceLine('الإجمالي', order.totalAmount, big: true),
            ),
            const SizedBox(height: 18),
            if (order.status == 'pending')
              ElevatedButton(
                onPressed: () => updateStatus(context, 'confirmed'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(52),
                ),
                child: const Text('تأكيد الطلب'),
              ),
            if (order.status == 'confirmed')
              ElevatedButton(
                onPressed: () => updateStatus(context, 'processing'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.orange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(52),
                ),
                child: const Text('قيد التجهيز'),
              ),
            if (order.status == 'processing')
              ElevatedButton(
                onPressed: () => updateStatus(context, 'delivered'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(52),
                ),
                child: const Text('تم التسليم'),
              ),
            if (order.status == 'pending') ...[
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => updateStatus(context, 'cancelled'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
                child: const Text('إلغاء الطلب'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _line(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          Text('$title: ', style: const TextStyle(color: AppColors.muted)),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _priceLine(String title, double value, {bool big = false}) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: big ? 20 : 16,
            fontWeight: big ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        const Spacer(),
        Text(
          '${value.toStringAsFixed(0)} ر.ي',
          style: TextStyle(
            fontSize: big ? 22 : 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(22),
      ),
      child: child,
    );
  }
}