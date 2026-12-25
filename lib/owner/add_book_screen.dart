import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../data/mock_books.dart';
import '../models/book.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _addBookFormKey = GlobalKey<FormState>();

  final TextEditingController _titleInput = TextEditingController();
  final TextEditingController _categoryInput = TextEditingController();
  final TextEditingController _authorInput = TextEditingController();
  final TextEditingController _stockInput = TextEditingController();
  final TextEditingController _costInput = TextEditingController();
  final TextEditingController _summaryInput = TextEditingController();

  void _saveBookAction() {
    if (_addBookFormKey.currentState!.validate()) {
      final newBook = Book(
        id: DateTime.now().millisecondsSinceEpoch,
        title: _titleInput.text.trim(),
        category: _categoryInput.text.trim(),
        author: _authorInput.text.trim(),
        quantity: int.parse(_stockInput.text.trim()),
        price: double.parse(_costInput.text.trim()),
        description: _summaryInput.text.trim(),
      );

      mockBooks.insert(0, newBook);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('��� ����� ������ �����!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    _titleInput.dispose();
    _categoryInput.dispose();
    _authorInput.dispose();
    _stockInput.dispose();
    _costInput.dispose();
    _summaryInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('����� ���� ����'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _addBookFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleInput,
                decoration: const InputDecoration(
                  label: Text('��� ������'),
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? '������ ����� ��� ������'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _categoryInput,
                decoration: const InputDecoration(
                  label: Text('������� (Novels, Science, Programming, Art...)'),
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? '������ ����� ����� ������'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _authorInput,
                decoration: const InputDecoration(
                  label: Text('��� ������'),
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? '������ ����� ��� ������'
                    : null,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _stockInput,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        label: Text('������ ��������'),
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.inventory),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return '���� ������';
                        if (int.tryParse(value) == null ||
                            int.parse(value) <= 0) {
                          return '���� ����� ������';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _costInput,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        label: Text('�����'),
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.attach_money),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return '���� �����';
                        if (double.tryParse(value) == null ||
                            double.parse(value) < 0) {
                          return '��� ��� ����';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _summaryInput,
                maxLines: 3,
                decoration: const InputDecoration(
                  label: Text('��� �� ������'),
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? '������ ����� ��� ����� ������'
                    : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveBookAction,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  '����� ������',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
