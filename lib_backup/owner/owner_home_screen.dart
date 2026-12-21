
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../shared/language_button.dart';
import '../repositories/auth_repository.dart';
import '../screens/login_screen.dart';
import '../shared/app_language.dart';
import '../shared/book_details_screen.dart';
import '../shared/search_widget.dart';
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

  Future<void> _logout() async {
    await _authRepository.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  final List<Map<String, dynamic>> _libraryBooks = [
    {
      'title': 'ط§ظ„ط®ظˆط§ط±ط²ظ…ظٹط§طھ ظˆظ‡ظٹط§ظƒظ„ ط§ظ„ط¨ظٹط§ظ†ط§طھ',
      'category': 'ط¨ط±ظ…ط¬ط©',
      'author': 'ط¯. ط£ط­ظ…ط¯ ظ…ط­ظ…ط¯',
      'quantity': 5,
      'price': 15000.0,
      'description': 'ظ…ط±ط¬ط¹ ط´ط§ظ…ظ„ ظ„ظپظ‡ظ… ط§ظ„ط®ظˆط§ط±ط²ظ…ظٹط§طھ ظˆظ‡ظٹط§ظƒظ„ ط§ظ„ط¨ظٹط§ظ†ط§طھ ظ„ظ„ظ…ط¨ط±ظ…ط¬ظٹظ†.',
    },
    {
      'title': 'ط§ظ„ط¨ط¤ط³ط§ط،',
      'category': 'ط±ظˆط§ظٹط§طھ',
      'author': 'ظپظٹظƒطھظˆط± ظ‡ظˆط¬ظˆ',
      'quantity': 2,
      'price': 10000.0,
      'description': 'ط±ظˆط§ظٹط© ط¹ط§ظ„ظ…ظٹط© ظƒظ„ط§ط³ظٹظƒظٹط© طھط¯ظˆط± ط£ط­ط¯ط§ط«ظ‡ط§ ظپظٹ ظپط±ظ†ط³ط§.',
    },
    {
      'title': 'ط£ط³ط§ط³ظٹط§طھ ظ‚ظˆط§ط¹ط¯ ط§ظ„ط¨ظٹط§ظ†ط§طھ',
      'category': 'ط¨ط±ظ…ط¬ط©',
      'author': 'ظ…. ط³ط§ظ…ط± ط§ظ„ط¹ظ„ظٹ',
      'quantity': 0,
      'price': 12000.0,
      'description': 'ط´ط±ط­ ظ…ظپطµظ„ ظ„طھطµظ…ظٹظ… ظ‚ظˆط§ط¹ط¯ ط§ظ„ط¨ظٹط§ظ†ط§طھ ظˆظ„ط؛ط© SQL.',
    },
  ];

  List<Map<String, dynamic>> _displayedBooks = [];
  int _unreadAlertsCount = 2;

  @override
  void initState() {
    super.initState();
    _displayedBooks = List.from(_libraryBooks);
  }

  void _searchBooks(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _displayedBooks = List.from(_libraryBooks);
      } else {
        _displayedBooks = _libraryBooks.where((book) {
          final titleMatch = book['title'].toString().toLowerCase().contains(
            query.toLowerCase(),
          );
          final categoryMatch = book['category']
              .toString()
              .toLowerCase()
              .contains(query.toLowerCase());
          final authorMatch = book['author'].toString().toLowerCase().contains(
            query.toLowerCase(),
          );
          return titleMatch || categoryMatch || authorMatch;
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
                Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications),
                      onPressed: () {
                        setState(() {
                          _unreadAlertsCount = 0;
                        });
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManageOrdersScreen(),
                          ),
                        );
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
                TextButton.icon(
                  onPressed: () {
                    AppLanguage.switchLanguage();
                  },
                  icon: const Icon(Icons.language, color: Colors.blue),
                  label: Text(
                    AppLanguage.text('change_lang'),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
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
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ManageOrdersScreen(),
                              ),
                            );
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
                      ? const Center(child: Text('ظ„ط§ طھظˆط¬ط¯ ظƒطھط¨ ظ…ط·ط§ط¨ظ‚ط© ظ„ظ„ط¨ط­ط«'))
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
                                  book['title'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '${book['category']} â€¢ ط§ظ„ظƒظ…ظٹط©: ${book['quantity']}',
                                ),
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BookDetailsScreen(
                                        title: book['title'],
                                        category: book['category'],
                                        author: book['author'],
                                        stockCount: book['quantity'],
                                        price: book['price'],
                                        description: book['description'],
                                        isOwner: true,
                                      ),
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
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddBookScreen(),
                  ),
                );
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

