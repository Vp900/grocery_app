import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> categories = [
      {'name': 'Vegetables', 'icon': '🥦'},
      {'name': 'Fruits', 'icon': '🍎'},
      {'name': 'Dairy', 'icon': '🥛'},
      {'name': 'Bakery', 'icon': '🍞'},
      {'name': 'Snacks', 'icon': '🍿'},
      {'name': 'Drinks', 'icon': '🥤'},
    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Container(
            width: 80,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.primaryLight,
                  child: Text(
                    cat['icon']!,
                    style: const TextStyle(fontSize: 30),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  cat['name']!,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
