import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class BookmarkPage extends StatefulWidget {
  final List<Map<String, dynamic>> bookmarkItems;
  final Function(String, String, String) onAddToCart;
  final Function(Map<String, dynamic>) onBuyNow;
  final Function(Map<String, dynamic>) onToggleBookmark;
  final bool Function(Map<String, dynamic>) isBookmarked;

  const BookmarkPage({
    super.key,
    required this.bookmarkItems,
    required this.onAddToCart,
    required this.onBuyNow,
    required this.onToggleBookmark,
    required this.isBookmarked,
  });

  @override
  State<BookmarkPage> createState() => _BookmarkPageState();
}

class _BookmarkPageState extends State<BookmarkPage> {
  void _clearAllBookmarks() {
    if (widget.bookmarkItems.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Hapus Semua Bookmark?', style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text('Semua buku yang tersimpan di bookmark akan dihapus.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                setState(() {
                  widget.bookmarkItems.clear();
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Semua bookmark berhasil dihapus 🗑️'),
                    backgroundColor: Colors.redAccent,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: const Text('Hapus', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buku Tersimpan 🔖', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff4F46E5),
        foregroundColor: Colors.white,
        actions: [
          if (widget.bookmarkItems.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              tooltip: 'Hapus Semua Bookmark',
              onPressed: _clearAllBookmarks,
            ),
        ],
      ),
      body: widget.bookmarkItems.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bookmark_border_rounded, size: 70, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Belum ada buku yang disimpan.',
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            SizedBox(height: 6),
            Text(
              'Tekan ikon bookmark pada buku favoritmu!',
              style: TextStyle(color: Colors.grey, fontSize: 12),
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
          itemCount: widget.bookmarkItems.length,
          itemBuilder: (context, index) {
            final item = widget.bookmarkItems[index];
            return ProductCard(
              product: item,
              isBookmarked: widget.isBookmarked(item),
              onToggleBookmark: () {
                widget.onToggleBookmark(item);
                // PERBAIKAN: Menggunakan callback di dalam setState
                setState(() {});
              },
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