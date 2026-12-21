
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../models/book.dart';
import '../repositories/book_repository.dart';
import '../theme/app_theme.dart';
import 'book_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _repository = BookRepository();
  Future<List<Book>>? _searchFuture;

  void _onChanged(String value) {
    setState(() {
      _searchFuture = value.trim().isEmpty
          ? null
          : _repository.searchBooks(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          onChanged: _onChanged,
          decoration: const InputDecoration(
            hint: Text('Search by book name or category'),
            prefixIcon: Icon(Icons.search),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.secondary,
      ),
      body: FutureBuilder<List<Book>>(
        future: _searchFuture,
        builder: (context, snapshot) {
          if (_searchFuture == null) {
            return const Center(child: Text('Type to search'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          final List<Book> books = snapshot.data ?? [];

          if (books.isEmpty) {
            return const Center(child: Text('No results'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(
                    Icons.menu_book,
                    color: AppColors.primary,
                  ),
                  title: Text(book.title),
                  subtitle: Text('${book.author} - ${book.category}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetailsScreen(book: book),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

