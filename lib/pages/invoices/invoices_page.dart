import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../models/customer_order.dart';
import '../../services/order_service.dart';
import '../../widgets/empty_state.dart';
import 'invoice_details_page.dart';

class InvoicesPage extends StatelessWidget {
  const InvoicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<CustomerOrder>>(
      stream: OrderService.invoicesStream(),
      builder: (context, snapshot) {
        final invoices = snapshot.data ?? [];

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (invoices.isEmpty) {
          return const EmptyState(
            text: 'لا توجد فواتير حتى الآن',
            icon: Icons.receipt_long_outlined,
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'الفواتير',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 18),
            ...invoices.map(
                  (order) => Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  title: Text(
                    'فاتورة ${order.id}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('العميل: ${order.userId}'),
                  trailing: Text(
                    '${order.totalAmount.toStringAsFixed(0)} ر.ي',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => InvoiceDetailsPage(order: order),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}