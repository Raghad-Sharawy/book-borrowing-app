
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../theme/app_theme.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;

  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: const [AppThemeToggle()],
      ),
      body: Center(
        child: Text(
          '$title - coming soon',
          style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ),
    );
  }
}
