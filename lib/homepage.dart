import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "مرحباً بك ",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[900],
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "هذه هي الصفحة الرئيسية، يمكنك إضافة محتوياتك هنا.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blueGrey[600],
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.pinkAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(Icons.favorite, color: Colors.pink, size: 40),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "استكشف أحدث الميزات في تطبيقك!",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.pink[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "آخر الإضافات",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.blueGrey[800],
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              Column(
                children: [
                  _buildCard(Icons.home, "قسم المنازل"),
                  _buildCard(Icons.shopping_cart, "المنتجات"),
                  _buildCard(Icons.person, "الملف الشخصي"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(IconData icon, String title) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(icon, color: Colors.pink, size: 30),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
      ),
    );
  }
}
