import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

// 1. Kategori Novel
class NovelCategoryPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final List<Map<String, dynamic>> bookProducts;
  final List<Map<String, dynamic>> bookmarkItems;
  final Function(String, String, String) onAddToCart;
  final Function(Map<String, dynamic>) onBuyNow;
  final Function(Map<String, dynamic>) onToggleBookmark;
  final bool Function(Map<String, dynamic>) isBookmarked;

  const NovelCategoryPage({super.key, required this.cartItems, required this.bookProducts, required this.bookmarkItems, required this.onAddToCart, required this.onBuyNow, required this.onToggleBookmark, required this.isBookmarked});

  @override
  Widget build(BuildContext context) {
    final novelBooks = bookProducts.where((p) =>
        ['Janji', 'Cantik Itu Luka', 'Laut Bercerita', 'Namaku Alam', 'Tentang Kamu'].contains(p['title'])
    ).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kategori Novel 📚', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemCount: novelBooks.length,
          itemBuilder: (context, index) {
            final item = novelBooks[index];
            return ProductCard(
              product: item,
              isBookmarked: isBookmarked(item),
              onToggleBookmark: () => onToggleBookmark(item),
              onAddToCart: () => onAddToCart(
                item['title']!,
                item['price']!,
                item['image']!,
              ),
              onBuyNow: () => onBuyNow(item),
            );
          },
        ),
      ),
    );
  }
}

// 2. Kategori Komik
class ComicCategoryPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final List<Map<String, dynamic>> bookProducts;
  final List<Map<String, dynamic>> bookmarkItems;
  final Function(String, String, String) onAddToCart;
  final Function(Map<String, dynamic>) onBuyNow;
  final Function(Map<String, dynamic>) onToggleBookmark;
  final bool Function(Map<String, dynamic>) isBookmarked;

  const ComicCategoryPage({super.key, required this.cartItems, required this.bookProducts, required this.bookmarkItems, required this.onAddToCart, required this.onBuyNow, required this.onToggleBookmark, required this.isBookmarked});

  @override
  Widget build(BuildContext context) {
    final comicBooks = bookProducts.where((p) =>
        p['title'].toString().contains('One Piece')
    ).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kategori Komik 🗯️', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemCount: comicBooks.length,
          itemBuilder: (context, index) {
            final item = comicBooks[index];
            return ProductCard(
              product: item,
              isBookmarked: isBookmarked(item),
              onToggleBookmark: () => onToggleBookmark(item),
              onAddToCart: () => onAddToCart(
                item['title']!,
                item['price']!,
                item['image']!,
              ),
              onBuyNow: () => onBuyNow(item),
            );
          },
        ),
      ),
    );
  }
}

// 3. Kategori Edukasi / Pendidikan
class EducationCategoryPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final List<Map<String, dynamic>> bookProducts;
  final List<Map<String, dynamic>> bookmarkItems;
  final Function(String, String, String) onAddToCart;
  final Function(Map<String, dynamic>) onBuyNow;
  final Function(Map<String, dynamic>) onToggleBookmark;
  final bool Function(Map<String, dynamic>) isBookmarked;

  const EducationCategoryPage({super.key, required this.cartItems, required this.bookProducts, required this.bookmarkItems, required this.onAddToCart, required this.onBuyNow, required this.onToggleBookmark, required this.isBookmarked});

  @override
  Widget build(BuildContext context) {
    final educationBooks = bookProducts.where((p) =>
        ['Psikologi Pendidikan', 'Flutter', 'Gizi dan Kesehatan Anak'].contains(p['title'])
    ).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kategori Edukasi 🎓', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemCount: educationBooks.length,
          itemBuilder: (context, index) {
            final item = educationBooks[index];
            return ProductCard(
              product: item,
              isBookmarked: isBookmarked(item),
              onToggleBookmark: () => onToggleBookmark(item),
              onAddToCart: () => onAddToCart(
                item['title']!,
                item['price']!,
                item['image']!,
              ),
              onBuyNow: () => onBuyNow(item),
            );
          },
        ),
      ),
    );
  }
}