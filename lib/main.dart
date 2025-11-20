import 'package:flutter/material.dart';
import 'another_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController Controller1 = TextEditingController();
  TextEditingController Controller2 = TextEditingController();

  InputDecoration customInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade200,
      labelStyle: TextStyle(fontWeight: FontWeight.bold),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blue, width: 2),
      ),
    );
  }

  ButtonStyle customButtonStyle() {
    return ElevatedButton.styleFrom(
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      elevation: 4,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(" حقول الإدخال"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: Controller1,
              decoration: customInputDecoration("الحقل الأول"),
            ),
            SizedBox(height: 20),

            TextField(
              controller: Controller2,
              decoration: customInputDecoration("الحقل الثاني"),
            ),
            SizedBox(height: 30),

            ElevatedButton(
              style: customButtonStyle(),
              onPressed: () {
                Controller2.text = Controller1.text;
              },
              child: Text(" انسخ النص إلى الحقل الثاني "),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: customButtonStyle(),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SecondPage(value: Controller1.text),
                  ),
                );
              },
              child: Text("➜ انتقال للصفحة الثانية"),
            ),
          ],
        ),
      ),
    );
  }
}
