import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const Text(
            "CV",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.pink[800],
        ),
        body: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== Header =====
                Center(
                  child: Column(
                    children: const [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage(
                          "images/1000_F_919756907_qQZNPuUvsY1fPxFiqnjk9An2hIsY4U59.jpg",
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        "Marwa",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.pinkAccent,
                        ),
                      ),
                      Text(
                        "Programmer",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(thickness: 2),

                // ===== Contact Info =====

                   Column(
                    children: const [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          Text(
                            " Phone",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: Colors.pink),
                          ),
                          Text(
                            "778336748",
                            style:
                            TextStyle(fontSize: 12, color: Colors.pink),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            " Email",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: Colors.pink),
                          ),
                          Text(
                            "marwa@example.com",
                            style:
                            TextStyle(fontSize: 12, color: Colors.pink),
                          ),
                        ],
                      ),
                    ],
                  ),


                const Divider(thickness: 2),

                // ===== Skills =====
                const Center(
                  child: Text(
                    "Skills",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink),
                  ),
                ),
                const Divider(),
                const Text("• Flutter Development",
                    style: TextStyle(fontSize: 12)),
                const Text("• HTML & CSS", style: TextStyle(fontSize: 12)),
                const Text("• UI/UX Design", style: TextStyle(fontSize: 12)),
                const Text("• Dart Programming",
                    style: TextStyle(fontSize: 12)),

                const Divider(thickness: 2),

                // ===== Qualifications =====
                const Center(
                  child: Text(
                    "Academic Qualifications:",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink),
                  ),
                ),
                const Divider(),
                const Text(
                    "• Bachelor’s Degree in Computer Science, Sana’a University (2022)",
                    style: TextStyle(fontSize: 16)),
                const Text("• Diploma in Software Engineering (2020)",
                    style: TextStyle(fontSize: 16)),

                const Divider(thickness: 2),

                const Center(
                  child: Text(
                    "Work Experience:",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink),
                  ),
                ),
                const Divider(),
                const Text("• Programmer at XYZ Company (2023 - Present)",
                    style: TextStyle(fontSize: 16)),
                const Text("• Web Developer Intern at ABC Studio (2022)",
                    style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
