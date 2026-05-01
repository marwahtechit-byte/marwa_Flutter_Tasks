import 'package:flutter/material.dart';

class DisplayPage extends StatelessWidget {
  final List<List<String>> data;

  const DisplayPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.length <= 1) {
      return const Scaffold(
        body: Center(child: Text("لا توجد بيانات")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("عرض بيانات Excel"),
        backgroundColor: Colors.teal,
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor:
            MaterialStateProperty.all(Colors.teal.shade100),

            columns: data.first
                .map((e) => DataColumn(
              label: Text(
                e,
                style: const TextStyle(
                    fontWeight: FontWeight.bold),
              ),
            ))
                .toList(),

            rows: data
                .skip(1)
                .map((row) => DataRow(
              cells: row
                  .map((cell) => DataCell(Text(cell)))
                  .toList(),
            ))
                .toList(),
          ),
        ),
      ),
    );
  }
}