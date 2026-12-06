import 'package:flutter/material.dart';

import 'books_screen.dart';
import '../theme/app_theme.dart';

class BookCategory {
  final String name;
  final IconData icon;

  const BookCategory({required this.name, required this.icon});
}

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  // Mock data: later this list will come from the backend
  static const List<BookCategory> _categories = [
    BookCategory(name: 'Novels', icon: Icons.auto_stories),
    BookCategory(name: 'Science', icon: Icons.science),
    BookCategory(name: 'History', icon: Icons.account_balance),
    BookCategory(name: 'Programming', icon: Icons.computer),
    BookCategory(name: 'Children', icon: Icons.child_care),
    BookCategory(name: 'Art', icon: Icons.palette),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.secondary,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return GestureDetector(
            onTap: () {
              // Later: open the books list of this category
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BooksScreen(category: category.name),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(category.icon, size: 48, color: AppColors.primary),
                  const SizedBox(height: 12),
                  Text(
                    category.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
