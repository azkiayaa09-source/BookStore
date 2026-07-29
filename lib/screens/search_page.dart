import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class SearchPage extends StatefulWidget {
  final List<Map<String, dynamic>> bookProducts;
  final Function(String, String, String) onAddToCart;
  final Function(Map<String, dynamic>) onBuyNow;
  final Function(Map<String, dynamic>) onToggleBookmark;
  final bool Function(Map<String, dynamic>) isBookmarked;

  const SearchPage({
    super.key,
    required this.bookProducts,
    required this.onAddToCart,
    required this.onBuyNow,
    required this.onToggleBookmark,
    required this.isBookmarked,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredBooks = widget.bookProducts.where((book) {
      final title = book['title'].toString().toLowerCase();
      final author = book['author'].toString().toLowerCase();
      final searchLower = _query.toLowerCase();
      return title.contains(searchLower) || author.contains(searchLower);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: const InputDecoration(
            hintText: 'Cari judul buku atau penulis...',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
        ),
        backgroundColor: const Color(0xff4F46E5),
        foregroundColor: Colors.white,
        actions: [
          if (_query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
              },
            ),
        ],
      ),
      body: filteredBooks.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off_rounded, size: 70, color: Colors.grey),
            const SizedBox(height: 14),
            Text(
              'Buku "$_query" tidak ditemukan',
              style: const TextStyle(color: Colors.grey, fontSize: 15),
            ),
          ],
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemCount: filteredBooks.length,
          itemBuilder: (context, index) {
            final item = filteredBooks[index];
            return ProductCard(
              product: item,
              isBookmarked: widget.isBookmarked(item),
              onToggleBookmark: () => widget.onToggleBookmark(item),
              onAddToCart: () => widget.onAddToCart(
                item['title']!,
                item['price']!,
                item['image']!,
              ),
              onBuyNow: () => widget.onBuyNow(item),
            );
          },
        ),
      ),
    );
  }
}