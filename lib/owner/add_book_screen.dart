import 'package:flutter/material.dart';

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

  bool _isLoading = false;

  void _saveBookAction() {
    if (_addBookFormKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final Map<String, dynamic> bookPayload = {
        'title': _titleInput.text.trim(),
        'category': _categoryInput.text.trim(),
        'author': _authorInput.text.trim(),
        'quantity': int.parse(_stockInput.text.trim()),
        'price': double.parse(_costInput.text.trim()),
        'description': _summaryInput.text.trim(),
      };

      debugPrint('$bookPayload');

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم تجهيز بيانات الكتاب بنجاح!'),
          backgroundColor: Colors.green,
        ),
      );

      _addBookFormKey.currentState!.reset();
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
      appBar: AppBar(
        title: const Text('إضافة كتاب جديد'),
        centerTitle: true,
      ),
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
                  labelText: 'اسم الكتاب',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الرجاء إدخال اسم الكتاب';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _categoryInput,
                decoration: const InputDecoration(
                  labelText: 'التصنيف (مثلاً: روايات، برمجة، تاريخ)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الرجاء إدخال تصنيف الكتاب';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _authorInput,
                decoration: const InputDecoration(
                  labelText: 'اسم المؤلف',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الرجاء إدخال اسم المؤلف';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _stockInput,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'الكمية المتوفرة',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.inventory),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'أدخل الكمية';
                        }
                        if (int.tryParse(value) == null || int.parse(value) <= 0) {
                          return 'أدخل رقماً صحيحاً';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _costInput,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'السعر',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.attach_money),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'أدخل السعر';
                        }
                        if (double.tryParse(value) == null || double.parse(value) < 0) {
                          return 'سعر غير صالح';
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
                  labelText: 'وصف عن الكتاب',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الرجاء كتابة وصف مختصر للكتاب';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _saveBookAction,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                        'إضافة الكتاب',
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
