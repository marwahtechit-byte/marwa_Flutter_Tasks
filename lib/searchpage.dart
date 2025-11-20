import 'package:flutter/material.dart';

class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  TextEditingController _searchController = TextEditingController();

  List<String> items = [
    "هاتف",
    "كمبيوتر",
    "سماعات",
    "ساعة ذكية",
    "شاحن",
    "كيبورد",
    "ماوس",
    "تابلت",
  ];

  List<String> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = items;
  }

  void _filterItems(String query) {
    setState(() {
      filteredItems = items
          .where((item) =>
      item.toLowerCase().contains(query.toLowerCase()) ||
          item.contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [

          // صندوق البحث
          TextField(
            controller: _searchController,
            onChanged: _filterItems,
            decoration: InputDecoration(
              hintText: 'اكتب هنا للبحث...',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // عرض النتائج
          Expanded(
            child: filteredItems.isEmpty
                ? Center(
              child: Text(
                "لا توجد نتائج",
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
            )
                : ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text(filteredItems[index]),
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
