import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> product;
  final Function(String, String, String) onAddToCart;
  final VoidCallback onBuyNow;
  final VoidCallback onToggleBookmark;
  final bool isBookmarked;

  const ProductDetailPage({
    super.key,
    required this.product,
    required this.onAddToCart,
    required this.onBuyNow,
    required this.onToggleBookmark,
    required this.isBookmarked,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product['title'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff4F46E5),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: isBookmarked ? Colors.amber : Colors.white,
            ),
            onPressed: onToggleBookmark,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 280,
              color: Colors.grey.shade100,
              child: Image.asset(
                product['image'],
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Center(
                  child: Icon(Icons.book, size: 80, color: Color(0xff4F46E5)),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product['title'],
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xff1E293B)),
                        ),
                      ),
                      Text(
                        product['price'],
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xff4F46E5)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Penulis: ${product['author']}',
                    style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        product['rating'],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '(${product['reviews']})',
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const Spacer(),
                      Chip(
                        label: Text(product['year'], style: const TextStyle(fontSize: 11)),
                        backgroundColor: const Color(0xff4F46E5).withOpacity(0.1),
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(width: 6),
                      Chip(
                        label: Text(product['pages'], style: const TextStyle(fontSize: 11)),
                        backgroundColor: const Color(0xff4F46E5).withOpacity(0.1),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                  const Divider(height: 30),
                  const Text(
                    'Sinopsis Buku',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xff1E293B)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product['synopsis'],
                    style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.6),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xff4F46E5)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  onAddToCart(product['title'], product['price'], product['image']);
                },
                icon: const Icon(Icons.shopping_cart_outlined, color: Color(0xff4F46E5), size: 18),
                label: const Text('+ Keranjang', style: TextStyle(color: Color(0xff4F46E5), fontSize: 14)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff4F46E5),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  onBuyNow();
                },
                child: const Text('Beli Sekarang', style: TextStyle(color: Colors.white, fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}