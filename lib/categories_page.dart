import 'package:flutter/material.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('التصنيفات'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          _buildCategoryCard('عطور رجالية', Colors.blue, 15),
          _buildCategoryCard('عطور نسائية',  Colors.pink, 20),
          _buildCategoryCard('عطور عائلية',  Colors.purple, 12),
          _buildCategoryCard('عطور فاخرة', Colors.amber, 8),
          _buildCategoryCard('عطور ملكية', Colors.green, 10),
          _buildCategoryCard('عطور صيفية', Colors.orange, 18),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String title, Color color, int productCount) {
    return Card(
      elevation: 4,//ارتفاع الظل أسفل البطاقة
      child: InkWell(//جعل البطاقة قابلة للنقر
        onTap: () {
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getCategoryIcon(title),
                color: color,
                size: 30,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(

                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 5),
            Text(
              '$productCount منتج',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String title) {
    switch (title) {
      case 'عطور رجالية':
        return Icons.man;
      case 'عطور نسائية':
        return Icons.woman;
      case 'عطور عائلية':
        return Icons.family_restroom;
      case 'عطور فاخرة':
        return Icons.diamond;
      case 'عطور ملكية':
        return Icons.batch_prediction;
      case 'عطور صيفية':
        return Icons.wb_sunny;
      default:
        return Icons.category;
    }
  }
}