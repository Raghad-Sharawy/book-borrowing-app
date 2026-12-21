
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

class BookDetailsScreen extends StatelessWidget {
  final String title;
  final String category;
  final String author;
  final int stockCount;
  final double price;
  final String description;
  final bool isOwner;

  const BookDetailsScreen({
    super.key,
    required this.title,
    required this.category,
    required this.author,
    required this.stockCount,
    required this.price,
    required this.description,
    this.isOwner = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('طھظپط§طµظٹظ„ ط§ظ„ظƒطھط§ط¨'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.menu_book, size: 80, color: Colors.blue),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Chip(
                  label: Text(category),
                  backgroundColor: Colors.blue.shade100,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.person_outline, size: 20, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  'ط§ظ„ظ…ط¤ظ„ظپ: $author',
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
            const Divider(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _createDetailBox(
                  icon: Icons.attach_money,
                  label: 'ط³ط¹ط± ط§ظ„ط§ط³طھط¹ط§ط±ط©',
                  value: '$price ظ„.ط³',
                  color: Colors.green,
                ),
                _createDetailBox(
                  icon: Icons.inventory_2_outlined,
                  label: 'ط§ظ„ظƒظ…ظٹط© ط§ظ„ظ…طھظˆظپط±ط©',
                  value: stockCount > 0 ? '$stockCount ظ†ط³ط®' : 'ط؛ظٹط± ظ…طھظˆظپط±',
                  color: stockCount > 0 ? Colors.blue : Colors.red,
                ),
              ],
            ),
            const Divider(height: 30),
            const Text(
              'ظ†ط¨ط°ط© ط¹ظ† ط§ظ„ظƒطھط§ط¨:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 30),
            if (!isOwner)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: stockCount > 0
                      ? () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('طھظ…طھ ط¥ط¶ط§ظپط© ط§ظ„ظƒطھط§ط¨ ط¥ظ„ظ‰ ط³ظ„ط© ط§ظ„ط§ط³طھط¹ط§ط±ط©'),
                            ),
                          );
                        }
                      : null,
                  icon: const Icon(Icons.shopping_cart_checkout),
                  label: const Text(
                    'ط·ظ„ط¨ ط§ط³طھط¹ط§ط±ط© ط§ظ„ظƒطھط§ط¨',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _createDetailBox({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}


