
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../repositories/order_repository.dart';

import '../data/mock_books.dart';
import '../models/book.dart';
import '../models/borrow_order.dart';

import '../theme/app_theme.dart';

class BorrowRequestScreen extends StatefulWidget {
  final Book initialBook;

  const BorrowRequestScreen({super.key, required this.initialBook});

  @override
  State<BorrowRequestScreen> createState() => _BorrowRequestScreenState();
}

class _BorrowRequestScreenState extends State<BorrowRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _locationController = TextEditingController();
  final _paymentController = TextEditingController();
  final List<Book> _books = [];
  final Map<int, DateTime> _returnDates = {};
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _books.add(widget.initialBook);
  }

  @override
  void dispose() {
    _locationController.dispose();
    _paymentController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _pickReturnDate(Book book) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _returnDates[book.id] ?? now.add(const Duration(days: 7)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _returnDates[book.id] = picked;
    });
  }

  void _addBook() {
    final available = mockBooks
        .where(
          (book) =>
              book.quantity > 0 &&
              !_books.any((selected) => selected.id == book.id),
        )
        .toList();

    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        if (available.isEmpty) {
          return const SizedBox(
            height: 120,
            child: Center(child: Text('No more books available')),
          );
        }
        return ListView(
          children: [
            for (final book in available)
              ListTile(
                title: Text(book.title),
                subtitle: Text(book.author),
                onTap: () {
                  setState(() {
                    _books.add(book);
                  });
                  Navigator.pop(sheetContext);
                },
              ),
          ],
        );
      },
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final messenger = ScaffoldMessenger.of(context);

    final missingDate = _books.any(
      (book) => !_returnDates.containsKey(book.id),
    );
    if (missingDate) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Choose a return date for every book')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await OrderRepository.instance.createOrder(
        items: [
          for (final book in _books)
            OrderItem(book: book, returnDate: _returnDates[book.id]!),
        ],
        location: _locationController.text.trim(),
        paymentInfo: _paymentController.text.trim(),
      );
      if (!mounted) return;
      Navigator.pop(context);
      messenger.showSnackBar(
        const SnackBar(content: Text('Borrow request sent')),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Could not send the request, please try again'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Borrow Request'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.secondary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Books',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              for (final book in _books)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(
                      Icons.calendar_today,
                      color: AppColors.primary,
                    ),
                    title: Text(book.title),
                    subtitle: Text(
                      _returnDates[book.id] == null
                          ? 'Tap to choose the return date'
                          : 'Return on ${_formatDate(_returnDates[book.id]!)}',
                    ),
                    trailing: _books.length > 1
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() {
                                _books.remove(book);
                                _returnDates.remove(book.id);
                              });
                            },
                          )
                        : null,
                    onTap: () => _pickReturnDate(book),
                  ),
                ),
              TextButton.icon(
                onPressed: _addBook,
                icon: const Icon(Icons.add),
                label: const Text('Add another book'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  label: Text('Delivery location'),
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter the delivery location'.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _paymentController,
                decoration: const InputDecoration(
                  label: Text('Payment information'),
                  prefixIcon: Icon(Icons.payments),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter the payment information'.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Send request'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

