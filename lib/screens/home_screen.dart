import 'package:flutter/material.dart';

import '../owner/owner_home_screen.dart';
import '../models/user_role.dart';
import '../widgets/placeholder_screen.dart';
import 'categories_screen.dart';

class HomeScreen extends StatefulWidget {
  final UserRole role;

  const HomeScreen({super.key, required this.role});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  List<Widget> get _pages {
    if (widget.role == UserRole.owner) {
      return const [
        CategoriesScreen(),
        PlaceholderScreen(title: 'Library Orders'),
        PlaceholderScreen(title: 'Add Book'),
      ];
    }
    return const [
      CategoriesScreen(showBorrowerActions: true),
      PlaceholderScreen(title: 'Favorites'),
      PlaceholderScreen(title: 'My Orders'),
    ];
  }

  List<NavigationDestination> get _destinations {
    if (widget.role == UserRole.owner) {
      return const [
        NavigationDestination(icon: Icon(Icons.menu_book), label: 'Books'),
        NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Orders'),
        NavigationDestination(icon: Icon(Icons.add_circle), label: 'Add Book'),
      ];
    }
    return const [
      NavigationDestination(icon: Icon(Icons.menu_book), label: 'Books'),
      NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
      NavigationDestination(icon: Icon(Icons.receipt_long), label: 'My Orders'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    // The owner has a dedicated home screen
    if (widget.role == UserRole.owner) {
      return const OwnerHomeScreen();
    }
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        destinations: _destinations,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
