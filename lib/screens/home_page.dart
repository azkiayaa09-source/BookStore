import 'package:flutter/material.dart';
import '../widgets/menu_item.dart';
import '../widgets/product_card.dart';
import 'bookmark_page.dart';
import 'search_page.dart';
import 'category_pages.dart';
import 'order_status_page.dart';
import 'shipping_tracking_page.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final List<Map<String, String>> orderList;
  final List<Map<String, dynamic>> bookProducts;
  final List<Map<String, dynamic>> bookmarkItems;
  final Function(String, String, String) onAddToCart;
  final Function(Map<String, dynamic>) onBuyNow;
  final Function(Map<String, dynamic>) onToggleBookmark;
  final bool Function(Map<String, dynamic>) isBookmarked;

  const HomePage({
    super.key,
    required this.cartItems,
    required this.orderList,
    required this.bookProducts,
    required this.bookmarkItems,
    required this.onAddToCart,
    required this.onBuyNow,
    required this.onToggleBookmark,
    required this.isBookmarked,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff4F46E5), Color(0xff3730A3)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Halo, Pembaca! 👋', style: TextStyle(color: Colors.white70, fontSize: 13)),
                          SizedBox(height: 2),
                          Text('Mau baca apa hari ini?', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.bookmark_rounded, color: Colors.white),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BookmarkPage(
                                  bookmarkItems: bookmarkItems,
                                  onAddToCart: onAddToCart,
                                  onBuyNow: onBuyNow,
                                  onToggleBookmark: onToggleBookmark,
                                  isBookmarked: isBookmarked,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SearchPage(
                            bookProducts: bookProducts,
                            onAddToCart: onAddToCart,
                            onBuyNow: onBuyNow,
                            onToggleBookmark: onToggleBookmark,
                            isBookmarked: isBookmarked,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search_rounded, color: Color(0xff4F46E5)),
                          SizedBox(width: 12),
                          Text(
                            'Cari buku atau penulis favorit...',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 5,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
                children: [
                  MenuItem(
                    icon: Icons.auto_stories_rounded,
                    title: 'Novel',
                    bgColor: const Color(0xffEEF2FF),
                    iconColor: const Color(0xff4F46E5),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NovelCategoryPage(cartItems: cartItems, bookProducts: bookProducts, bookmarkItems: bookmarkItems, onAddToCart: onAddToCart, onBuyNow: onBuyNow, onToggleBookmark: onToggleBookmark, isBookmarked: isBookmarked))),
                  ),
                  MenuItem(
                    icon: Icons.menu_book_rounded,
                    title: 'Komik',
                    bgColor: const Color(0xffFEF3C7),
                    iconColor: const Color(0xffD97706),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ComicCategoryPage(cartItems: cartItems, bookProducts: bookProducts, bookmarkItems: bookmarkItems, onAddToCart: onAddToCart, onBuyNow: onBuyNow, onToggleBookmark: onToggleBookmark, isBookmarked: isBookmarked))),
                  ),
                  MenuItem(
                    icon: Icons.school_rounded,
                    title: 'Edukasi',
                    bgColor: const Color(0xffECFDF5),
                    iconColor: const Color(0xff059669),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EducationCategoryPage(cartItems: cartItems, bookProducts: bookProducts, bookmarkItems: bookmarkItems, onAddToCart: onAddToCart, onBuyNow: onBuyNow, onToggleBookmark: onToggleBookmark, isBookmarked: isBookmarked))),
                  ),
                  MenuItem(
                    icon: Icons.receipt_long_rounded,
                    title: 'Pesanan',
                    bgColor: const Color(0xffFCE7F3),
                    iconColor: const Color(0xffDB2777),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => OrderStatusPage(orderList: orderList))),
                  ),
                  MenuItem(
                    icon: Icons.local_shipping_rounded,
                    title: 'Lacak',
                    bgColor: const Color(0xffE0F2FE),
                    iconColor: const Color(0xff0284C7),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ShippingTrackingPage(orderList: orderList))),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                height: 155,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xff06B6D4), Color(0xff3B82F6)],
                  ),
                  boxShadow: [
                    BoxShadow(color: const Color(0xff3B82F6).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6)),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(8)),
                        child: const Text('PROMO SPESIAL', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Diskon Literasi hingga 30%',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Potongan harga menarik untuk buku pilihan hari ini!',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Rekomendasi Untukmu 📚',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xff1E293B)),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.72,
                ),
                itemCount: bookProducts.length,
                itemBuilder: (context, index) {
                  final item = bookProducts[index];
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
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}