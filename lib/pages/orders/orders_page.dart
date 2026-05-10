import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../models/customer_order.dart';
import '../../services/order_service.dart';
import '../../widgets/empty_state.dart';
import 'order_details_page.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  String statusText(String status) {
    if (status == 'confirmed') return 'تم تأكيد الطلب';
    if (status == 'processing') return 'قيد التجهيز';
    if (status == 'delivered') return 'تم التسليم';
    if (status == 'cancelled') return 'ملغي';
    return 'بانتظار التأكيد';
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<CustomerOrder>>(
      stream: OrderService.ordersStream(),
      builder: (context, snapshot) {
        final orders = snapshot.data ?? [];

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (orders.isEmpty) {
          return const EmptyState(text: 'لا توجد طلبات');
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: orders.map((order) {
            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('رقم العميل: ${order.userId}'),
                  Text('الحالة: ${statusText(order.status)}'),
                  Text('الإجمالي: ${order.totalAmount.toStringAsFixed(0)} ر.س'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: const Text('عرض'),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => OrderDetailsPage(order: order),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (order.status == 'pending')
                        Expanded(
                          child: ElevatedButton(
                            child: const Text('قبول'),
                            onPressed: () {
                              OrderService.updateStatus(
                                orderId: order.id,
                                  status: 'confirmed',
                              );
                            },
                          ),
                        ),
                      const SizedBox(width: 8),
                      if (order.status == 'pending')
                        Expanded(
                          child: OutlinedButton(
                            child: const Text('إلغاء'),
                            onPressed: () {
                              OrderService.updateStatus(
                                orderId: order.id,
                                status: 'cancelled',
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }
}