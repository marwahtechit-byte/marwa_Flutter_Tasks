import 'dart:io';
import 'package:flutter/material.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'display_page.dart';
import 'firebase_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = false;

  Future<void> uploadToFirebase(List<List<String>> data) async {
    final firestore = FirebaseFirestore.instance;

    var oldData = await firestore.collection('excel_data').get();
    for (var doc in oldData.docs) {
      await doc.reference.delete();
    }

    List<String> headers = data.first;

    for (int i = 1; i < data.length; i++) {
      Map<String, dynamic> rowData = {};

      for (int j = 0; j < headers.length; j++) {
        var value = data[i][j];
        rowData[headers[j]] = double.tryParse(value) ?? value;
      }

      await firestore.collection('excel_data').add(rowData);
    }
  }

  Future<void> pickAndReadExcel() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );

    if (result != null) {
      setState(() => isLoading = true);

      File file = File(result.files.single.path!);
      var bytes = file.readAsBytesSync();
      var excel = Excel.decodeBytes(bytes);

      List<List<String>> data = [];

      for (var table in excel.tables.keys) {
        for (var row in excel.tables[table]!.rows) {
          data.add(
            row.map((cell) => cell?.value.toString() ?? '').toList(),
          );
        }
      }
   //بعد ماقراء دالة الاكسل استدعيت دالة رفع البيانات الى الفير بيس
      await uploadToFirebase(data);

      setState(() => isLoading = false);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DisplayPage(data: data),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Excel + Firebase"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      body: Center(
        child: Card(
          elevation: 8,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: SizedBox(
              width: 280,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Icon(Icons.table_chart,
                      size: 60, color: Colors.teal),

                  const SizedBox(height: 15),

                  const Text(
                    " قراءة Excel",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: pickAndReadExcel,
                    icon: const Icon(Icons.upload_file),
                    label: const Text("اختيار Excel"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white60,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FirebasePage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.cloud),
                    label: const Text("عرض من Firebase"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white60,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                  ),

                  const SizedBox(height: 15),

                  if (isLoading)
                    const CircularProgressIndicator(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}