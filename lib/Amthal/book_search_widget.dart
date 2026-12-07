import 'package:flutter/material.dart';
import 'app_language.dart';

enum SearchFilterType { name, category }

class BookSearchWidget extends StatefulWidget {
  final Function(String query, SearchFilterType filterType) onSearch;

  const BookSearchWidget({super.key, required this.onSearch});

  @override
  State<BookSearchWidget> createState() => _BookSearchWidgetState();
}

class _BookSearchWidgetState extends State<BookSearchWidget> {
  final TextEditingController _searchController = TextEditingController();
  SearchFilterType _selectedFilter = SearchFilterType.name;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = AppLanguage.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _searchController,
          onChanged: (text) {
            setState(() {});
            widget.onSearch(text, _selectedFilter);
          },
          decoration: InputDecoration(
            hintText: lang.tr('search_hint'),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                      widget.onSearch('', _selectedFilter);
                    },
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ChoiceChip(
              label: Text(lang.tr('by_name')),
              selected: _selectedFilter == SearchFilterType.name,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _selectedFilter = SearchFilterType.name);
                  widget.onSearch(_searchController.text, _selectedFilter);
                }
              },
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              label: Text(lang.tr('by_category')),
              selected: _selectedFilter == SearchFilterType.category,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _selectedFilter = SearchFilterType.category);
                  widget.onSearch(_searchController.text, _selectedFilter);
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}
