import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../data/mock_books.dart';
import '../models/book.dart';
import '../repositories/auth_repository.dart';
import '../screens/book_details_screen.dart';
import '../screens/login_screen.dart';
import '../shared/app_language.dart';
import '../shared/language_button.dart';
import '../shared/search_widget.dart';
import '../theme/app_theme.dart';
import 'add_book_screen.dart';
import 'manage_orders_screen.dart';
import 'owner_report_screen.dart';

class OwnerHomeScreen extends StatefulWidget {
  const OwnerHomeScreen({super.key});

  @override
  State<OwnerHomeScreen> createState() => _OwnerHomeScreenState();
}

class _OwnerHomeScreenState extends State<OwnerHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final AuthRepository _authRepository = AuthRepository();

  List<Book> _displayedBooks = [];
  int _unreadAlertsCount = 1;

  @override
  void initState() {
    super.initState();
    _displayedBooks = List.from(mockBooks);
  }

  void _refreshBooks() {
    _searchBooks(_searchController.text);
  }

  Future<void> _logout() async {
    await _authRepository.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _searchBooks(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _displayedBooks = List.from(mockBooks);
      } else {
        final q = query.toLowerCase();
        _displayedBooks = mockBooks.where((book) {
          return book.title.toLowerCase().contains(q) ||
              book.category.toLowerCase().contains(q) ||
              book.author.toLowerCase().contains(q);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLanguage.selectedLanguage,
      builder: (context, locale, child) {
        return Directionality(
          textDirection: locale.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              title: Text(AppLanguage.text('app_title')),
              actions: [
                const LanguageButton(),
                const AppThemeToggle(),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications),
                      onPressed: () async {
                        setState(() {
                          _unreadAlertsCount = 0;
                        });
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManageOrdersScreen(),
                          ),
                        );
                        _refreshBooks();
                      },
                    ),
                    if (_unreadAlertsCount > 0)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: CircleAvatar(
                          radius: 9,
                          backgroundColor: Colors.red,
                          child: Text(
                            '$_unreadAlertsCount',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                IconButton(
                  tooltip: 'Log out',
                  onPressed: _logout,
                  icon: const Icon(Icons.logout),
                ),
              ],
            ),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ManageOrdersScreen(),
                              ),
                            );
                            _refreshBooks();
                          },
                          icon: const Icon(Icons.list_alt),
                          label: Text(AppLanguage.text('manage_orders')),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const OwnerReportScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.bar_chart),
                          label: Text(AppLanguage.text('reports')),
                        ),
                      ),
                    ],
                  ),
                ),
                BookSearchBar(
                  controller: _searchController,
                  onChanged: _searchBooks,
                  placeholderText: AppLanguage.text('search_hint'),
                ),
                Expanded(
                  child: _displayedBooks.isEmpty
                      ? const Center(child: Text('لا توجد كتب مطابقة للبحث'))
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          itemCount: _displayedBooks.length,
                          itemBuilder: (context, index) {
                            final book = _displayedBooks[index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                leading: const Icon(
                                  Icons.book,
                                  color: Colors.blue,
                                  size: 36,
                                ),
                                title: Text(
                                  book.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '${book.category} • الكمية: ${book.quantity}',
                                ),
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          BookDetailsScreen(book: book),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () async {
                final added = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddBookScreen(),
                  ),
                );
                if (added == true) {
                  _refreshBooks();
                }
              },
              icon: const Icon(Icons.add),
              label: Text(AppLanguage.text('add_book')),
            ),
          ),
        );
      },
    );
  }
}
