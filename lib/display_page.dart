import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DisplayPage extends StatelessWidget {
  final List<List<String>> data;

  const DisplayPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('عرض البيانات')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: data.first
              .map((e) => DataColumn(label: Text(e)))
              .toList(),
          rows: data
              .skip(1)
              .map(
                (row) => DataRow(
              cells: row
                  .map((cell) => DataCell(Text(cell)))
                  .toList(),
            ),
          )
              .toList(),
        ),
      ),
    );
  }
}
