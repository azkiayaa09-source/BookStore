import 'package:flutter/material.dart';
import 'category_pages.dart';

class CategoryTabScreen extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final List<Map<String, dynamic>> bookProducts;
  final List<Map<String, dynamic>> bookmarkItems;
  final Function(String, String, String) onAddToCart;
  final Function(Map<String, dynamic>) onBuyNow;
  final Function(Map<String, dynamic>) onToggleBookmark;
  final bool Function(Map<String, dynamic>) isBookmarked;

  const CategoryTabScreen({
    super.key,
    required this.cartItems,
    required this.bookProducts,
    required this.bookmarkItems,
    required this.onAddToCart,
    required this.onBuyNow,
    required this.onToggleBookmark,
    required this.isBookmarked,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori Buku 📖', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff4F46E5),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCategoryItem(
            context,
            'Novel',
            'Kumpulan novel fiksi, sastra, dan best seller',
            Icons.auto_stories_rounded,
            const Color(0xffEEF2FF),
            const Color(0xff4F46E5),
                () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => NovelCategoryPage(cartItems: cartItems, bookProducts: bookProducts, bookmarkItems: bookmarkItems, onAddToCart: onAddToCart, onBuyNow: onBuyNow, onToggleBookmark: onToggleBookmark, isBookmarked: isBookmarked)),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildCategoryItem(
            context,
            'Komik',
            'Komik seru dan manga populer',
            Icons.menu_book_rounded,
            const Color(0xffFEF3C7),
            const Color(0xffD97706),
                () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ComicCategoryPage(cartItems: cartItems, bookProducts: bookProducts, bookmarkItems: bookmarkItems, onAddToCart: onAddToCart, onBuyNow: onBuyNow, onToggleBookmark: onToggleBookmark, isBookmarked: isBookmarked)),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildCategoryItem(
            context,
            'Pendidikan / Edukasi',
            'Buku pelajaran, psikologi, dan pengembangan diri',
            Icons.school_rounded,
            const Color(0xffECFDF5),
            const Color(0xff059669),
                () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EducationCategoryPage(cartItems: cartItems, bookProducts: bookProducts, bookmarkItems: bookmarkItems, onAddToCart: onAddToCart, onBuyNow: onBuyNow, onToggleBookmark: onToggleBookmark, isBookmarked: isBookmarked)),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      Color bgColor,
      Color iconColor,
      VoidCallback onTap,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}