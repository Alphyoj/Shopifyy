import 'package:flutter/material.dart';
import '../../controllers/product_controller.dart';

class SearchSortBar extends StatefulWidget {
  final String initial;
  final SortMode sort;
  final ValueChanged<String> onChanged;
  final ValueChanged<SortMode> onSort;
  const SearchSortBar({super.key, required this.initial, required this.sort, required this.onChanged, required this.onSort});

  @override
  State<SearchSortBar> createState() => _SearchSortBarState();
}

class _SearchSortBarState extends State<SearchSortBar> {
  late final TextEditingController _c = TextEditingController(text: widget.initial);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _c,
              decoration: InputDecoration(
                hintText: 'Search products',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onChanged: widget.onChanged,
            ),
          ),
          const SizedBox(width: 12),
          PopupMenuButton<SortMode>(
            tooltip: 'Sort',
            initialValue: widget.sort,
            onSelected: widget.onSort,
            itemBuilder: (ctx) => const [
              PopupMenuItem(value: SortMode.none, child: Text('Default')),
              PopupMenuItem(value: SortMode.priceLowHigh, child: Text('Price: Low → High')),
              PopupMenuItem(value: SortMode.priceHighLow, child: Text('Price: High → Low')),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [Icon(Icons.sort), SizedBox(width: 6), Text('Sort')],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
