import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../models/customer_order.dart';
import '../../models/product.dart';
import '../../services/order_service.dart';
import '../../services/product_service.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Product>>(
      stream: ProductService.productsStream(),
      builder: (context, productSnapshot) {
        return StreamBuilder<List<CustomerOrder>>(
          stream: OrderService.ordersStream(),
          builder: (context, orderSnapshot) {
            final products = productSnapshot.data ?? [];
            final orders = orderSnapshot.data ?? [];

            final pendingOrders = orders.where((o) {
              return o.status == 'pending' || o.status == 'بانتظار التأكيد';
            }).length;

            final totalSales = orders.where((o) {
              return o.status == 'confirmed' ||
                  o.status == 'processing' ||
                  o.status == 'delivered' ||
                  o.status == 'تم تأكيد الطلب' ||
                  o.status == 'قيد التجهيز' ||
                  o.status == 'تم التسليم';
            }).fold<double>(0, (sum, order) => sum + order.totalAmount);

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'مرحباً بك',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text(
                  'إحصائيات المتجر',
                  style: TextStyle(color: AppColors.muted),
                ),
                const SizedBox(height: 20),
                _DashboardCard(
                  title: 'إجمالي الطلبات',
                  value: orders.length.toString(),
                  icon: Icons.shopping_bag_outlined,
                ),
                _DashboardCard(
                  title: 'طلبات بانتظار التأكيد',
                  value: pendingOrders.toString(),
                  icon: Icons.access_time,
                  color: AppColors.orange,
                ),
                _DashboardCard(
                  title: 'إجمالي المنتجات',
                  value: products.length.toString(),
                  icon: Icons.inventory_2_outlined,
                ),
                _DashboardCard(
                  title: 'إجمالي المبيعات',
                  value: '${totalSales.toStringAsFixed(0)} ر.ي',
                  icon: Icons.trending_up,
                  color: AppColors.green,
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _DashboardCard({
    required this.title,
    required this.value,
    required this.icon,
    this.color = AppColors.navy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(title, style: const TextStyle(color: AppColors.muted)),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}