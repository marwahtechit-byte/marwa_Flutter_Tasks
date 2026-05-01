import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebasePage extends StatefulWidget {
  const FirebasePage({super.key});

  @override
  State<FirebasePage> createState() => _FirebasePageState();
}

class _FirebasePageState extends State<FirebasePage> {
  final TextEditingController columnController = TextEditingController();
  final TextEditingController valueController = TextEditingController();

  String selectedOperator = "=";
  bool isFilter = false;

  Query getQuery() {
    var collection = FirebaseFirestore.instance.collection('excel_data');

    if (!isFilter) return collection;//اذا الفترة غير مفعلة يرجع كل البيانات

    String column = columnController.text.trim();
    String value = valueController.text.trim();

    if (column.isEmpty || value.isEmpty) return collection;

    if (selectedOperator == "=") {
      return collection.where(column, isEqualTo: value);
    } else if (selectedOperator == ">") {
      return collection.where(column, isGreaterThan: double.tryParse(value));
    } else if (selectedOperator == "<") {
      return collection.where(column, isLessThan: double.tryParse(value));
    }

    return collection;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Firebase Data"),
        backgroundColor: Colors.teal,
      ),

      body: Column(
        children: [

          // التحكم
          Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() => isFilter = false);
                          },
                          child: const Text("عرض الكل"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() => isFilter = true);
                          },
                          child: const Text("فلترة"),
                        ),
                      ),
                    ],
                  ),

                  if (isFilter) ...[
                    const SizedBox(height: 10),

                    TextField(
                      controller: columnController,
                      decoration:
                      const InputDecoration(labelText: "اسم العمود"),
                    ),

                    DropdownButton<String>(
                      value: selectedOperator,
                      items: [">", "<", "="]
                          .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) {
                        setState(() => selectedOperator = val!);
                      },
                    ),

                    TextField(
                      controller: valueController,
                      decoration:
                      const InputDecoration(labelText: "القيمة"),
                    ),

                    ElevatedButton(
                      onPressed: () => setState(() {}),
                      child: const Text("تطبيق الفلترة"),
                    ),
                  ]
                ],
              ),
            ),
          ),

          // عرض البيانات
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: getQuery().snapshots(),
              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("لا توجد بيانات"));
                }

                var docs = snapshot.data!.docs;

                Map<String, dynamic> first =
                docs.first.data() as Map<String, dynamic>;

                List<String> headers = first.keys.toList();

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: headers
                        .map((h) => DataColumn(label: Text(h)))
                        .toList(),
                    rows: docs.map((doc) {
                      var data = doc.data() as Map<String, dynamic>;

                      return DataRow(
                        cells: headers.map((h) {
                          return DataCell(
                              Text(data[h]?.toString() ?? ""));
                        }).toList(),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}