
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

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
          content: Text('طھظ… طھط¬ظ‡ظٹط² ط¨ظٹط§ظ†ط§طھ ط§ظ„ظƒطھط§ط¨ ط¨ظ†ط¬ط§ط­!'),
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
        title: const Text('ط¥ط¶ط§ظپط© ظƒطھط§ط¨ ط¬ط¯ظٹط¯'),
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
                  label: Text('ط§ط³ظ… ط§ظ„ظƒطھط§ط¨'),
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'ط§ظ„ط±ط¬ط§ط، ط¥ط¯ط®ط§ظ„ ط§ط³ظ… ط§ظ„ظƒطھط§ط¨';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _categoryInput,
                decoration: const InputDecoration(
                  label: Text('ط§ظ„طھطµظ†ظٹظپ (ظ…ط«ظ„ط§ظ‹: ط±ظˆط§ظٹط§طھطŒ ط¨ط±ظ…ط¬ط©طŒ طھط§ط±ظٹط®)'),
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'ط§ظ„ط±ط¬ط§ط، ط¥ط¯ط®ط§ظ„ طھطµظ†ظٹظپ ط§ظ„ظƒطھط§ط¨';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _authorInput,
                decoration: const InputDecoration(
                  label: Text('ط§ط³ظ… ط§ظ„ظ…ط¤ظ„ظپ'),
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'ط§ظ„ط±ط¬ط§ط، ط¥ط¯ط®ط§ظ„ ط§ط³ظ… ط§ظ„ظ…ط¤ظ„ظپ';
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
                        label: Text('ط§ظ„ظƒظ…ظٹط© ط§ظ„ظ…طھظˆظپط±ط©'),
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.inventory),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'ط£ط¯ط®ظ„ ط§ظ„ظƒظ…ظٹط©';
                        }
                        if (int.tryParse(value) == null || int.parse(value) <= 0) {
                          return 'ط£ط¯ط®ظ„ ط±ظ‚ظ…ط§ظ‹ طµط­ظٹط­ط§ظ‹';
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
                        label: Text('ط§ظ„ط³ط¹ط±'),
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.attach_money),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'ط£ط¯ط®ظ„ ط§ظ„ط³ط¹ط±';
                        }
                        if (double.tryParse(value) == null || double.parse(value) < 0) {
                          return 'ط³ط¹ط± ط؛ظٹط± طµط§ظ„ط­';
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
                  label: Text('ظˆطµظپ ط¹ظ† ط§ظ„ظƒطھط§ط¨'),
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'ط§ظ„ط±ط¬ط§ط، ظƒطھط§ط¨ط© ظˆطµظپ ظ…ط®طھطµط± ظ„ظ„ظƒطھط§ط¨';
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
                        'ط¥ط¶ط§ظپط© ط§ظ„ظƒطھط§ط¨',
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

