import 'package:flutter/material.dart';

import '../data/mock_books.dart';
import '../models/book.dart';
import '../theme/app_theme.dart';

class BooksScreen extends StatelessWidget {
  final String category;

  const BooksScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<Book> books = mockBooks
        .where((book) => book.category == category)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.secondary,
      ),
      body: books.isEmpty
          ? const Center(child: Text('No books in this category yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                final bool available = book.quantity > 0;

                return GestureDetector(
                  onTap: () {
                    // Later: open the book details screen
                    print('Tapped: ${book.title}');
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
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
                    child: Row(
                      children: [
                        const Icon(
                          Icons.menu_book,
                          size: 44,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                book.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.secondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                book.author,
                                style: const TextStyle(color: Colors.black54),
                              ),
                              const SizedBox(height: 4),
                              Text('Price: ${book.price}'),
                            ],
                          ),
                        ),
                        Text(
                          available ? 'Available' : 'Out of stock',
                          style: TextStyle(
                            color: available ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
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
