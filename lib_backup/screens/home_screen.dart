
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import 'favorites_screen.dart';
import 'my_orders_screen.dart';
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
      return [
        CategoriesScreen(),
        PlaceholderScreen(title: 'Library Orders'),
        PlaceholderScreen(title: 'Add Book'),
      ];
    }
    return [
      CategoriesScreen(showBorrowerActions: true),
      FavoritesScreen(),
      MyOrdersScreen(),
    ];
  }

  List<NavigationDestination> get _destinations {
    if (widget.role == UserRole.owner) {
      return [
        NavigationDestination(icon: Icon(Icons.menu_book), label: 'Books'.tr),
        NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Orders'.tr),
        NavigationDestination(icon: Icon(Icons.add_circle), label: 'Add Book'.tr),
      ];
    }
    return [
      NavigationDestination(icon: Icon(Icons.menu_book), label: 'Books'.tr),
      NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'.tr),
      NavigationDestination(icon: Icon(Icons.receipt_long), label: 'My Orders'.tr),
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

