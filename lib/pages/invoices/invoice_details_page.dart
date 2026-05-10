import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../core/app_colors.dart';
import '../../models/customer_order.dart';

class InvoiceDetailsPage extends StatelessWidget {
  final CustomerOrder order;

  const InvoiceDetailsPage({super.key, required this.order});

  Future<void> printInvoice() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('LuxeStep Invoice', style: pw.TextStyle(fontSize: 26)),
              pw.SizedBox(height: 16),
              pw.Text('Order ID: ${order.id}'),
              pw.Text('User ID: ${order.userId}'),
              pw.Text('Status: ${order.status}'),
              pw.SizedBox(height: 16),
              pw.Text('Items:'),
              ...order.items.map((item) => pw.Text('- $item')),
              pw.Divider(),
              pw.Text('Total: ${order.totalAmount.toStringAsFixed(0)} YER'),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (_) async => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: Text('فاتورة ${order.id}'),
          actions: [
            IconButton(
              onPressed: printInvoice,
              icon: const Icon(Icons.print_outlined),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'LuxeStep',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'فاتورة طلب',
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const Divider(height: 30),
                  _info('رقم الطلب', order.id),
                  _info('رقم العميل', order.userId),
                  _info('الحالة', order.status),
                  const Divider(height: 30),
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
                  const Divider(height: 30),
                  _price('الإجمالي', order.totalAmount, big: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _info(String title, String value) {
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

  Widget _price(String title, double value, {bool big = false}) {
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