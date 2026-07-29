import 'package:flutter/material.dart';
import 'home_page.dart';
import 'category_tab_screen.dart';
import 'cart_page.dart';
import 'notification_page.dart';
import 'profile_page.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> cartItems = [];
  final List<Map<String, dynamic>> bookmarkItems = [];

  final List<Map<String, String>> orderList = [
    {
      'orderId': 'INV-20260625',
      'book': 'Flutter',
      'status': 'Selesai',
      'date': '20 Juni 2026',
      'payment': 'Transfer Bank',
      'shippingName': 'Azkia',
      'shippingAddress': 'Jl. Datu Kandang Haji RT. 03 Desa Halong Kec. Halong',
      'shippingStatus': 'Paket telah diterima oleh pembeli',
    },
  ];

  final List<Map<String, String>> notificationList = [
    {
      'title': 'Promo Literasi Nasional',
      'message': 'Diskon hingga 30% untuk pembelian novel pilihan!',
      'time': 'Kemarin',
      'type': 'promo',
    },
    {
      'title': 'Pesanan Selesai',
      'message': 'Pesanan INV-20260625 telah selesai.',
      'time': '20 Juni 2026',
      'type': 'order',
    },
  ];

  int unreadNotificationsCount = 2;

  Map<String, String> userProfile = {
    'name': 'Y/N',
    'email': 'azkiayaa09@email.com',
    'phone': '081234567890',
    'address': 'Jl. Datu Kandang Haji RT. 03 Desa Halong Kec. Halong',
    'member_tier': 'Gold Member',
    'balance': 'Rp 250.000',
    'coins': '1.500 Koin',
  };

  final List<Map<String, dynamic>> bookProducts = [
    {
      'title': 'Janji',
      'price': 'Rp 110.000',
      'image': 'assets/images/buku (1).jpeg',
      'author': 'Tere Liye',
      'rating': '4.8',
      'reviews': '124 ulasan',
      'pages': '360 halaman',
      'year': '2021',
      'synopsis': 'Sebuah perjalanan penuh makna tentang pencarian jati diri, janji masa lalu, dan pengorbanan hidup yang menggetarkan hati pembaca.'
    },
    {
      'title': 'Cantik Itu Luka',
      'price': 'Rp 110.000',
      'image': 'assets/images/buku (2).jpeg',
      'author': 'Eka Kurniawan',
      'rating': '4.9',
      'reviews': '310 ulasan',
      'pages': '504 halaman',
      'year': '2002',
      'synopsis': 'Kisah epik yang memadukan sejarah keluarga, tragedi kemanusiaan, dan unsur realisme magis di pesisir pulau Jawa.'
    },
    {
      'title': 'Laut Bercerita',
      'price': 'Rp 130.000',
      'image': 'assets/images/buku (3).jpeg',
      'author': 'Leila S. Chudori',
      'rating': '4.9',
      'reviews': '540 ulasan',
      'pages': '394 halaman',
      'year': '2017',
      'synopsis': 'Novel yang menceritakan perihnya masa Orde Baru, hilangnya para aktivis, serta keluarga yang ditinggalkan tanpa kepastian.'
    },
    {
      'title': 'Namaku Alam',
      'price': 'Rp 105.000',
      'image': 'assets/images/buku (4).jpeg',
      'author': 'Leila S. Chudori',
      'rating': '4.7',
      'reviews': '95 ulasan',
      'pages': '380 halaman',
      'year': '2023',
      'synopsis': 'Kelanjutan kisah dari semesta novel sebelumnya, menyoroti sudut pandang seorang anak dengan latar belakang masa lalu yang kelam.'
    },
    {
      'title': 'Tentang Kamu',
      'price': 'Rp 120.000',
      'image': 'assets/images/buku (5).jpeg',
      'author': 'Tere Liye',
      'rating': '4.8',
      'reviews': '215 ulasan',
      'pages': '524 halaman',
      'year': '2016',
      'synopsis': 'Pencarian warisan seorang wanita tua misterius di Paris, London, hingga pedesaan di Indonesia yang mengungkap lembaran hidup luar biasa.'
    },
    {
      'title': 'One Piece 02',
      'price': 'Rp 29.000',
      'image': 'assets/images/one piece 02.jpeg',
      'author': 'Eiichiro Oda',
      'rating': '4.9',
      'reviews': '430 ulasan',
      'pages': '200 halaman',
      'year': '2001',
      'synopsis': 'Petualangan Luffy dalam merekrut kru pertamanya, Zoro, serta pertarungan seru melawan bajak laut kapten Morgan.'
    },
    {
      'title': 'One Piece 04 (2023)',
      'price': 'Rp 33.000',
      'image': 'assets/images/one piece.jpeg',
      'author': 'Eiichiro Oda',
      'rating': '4.9',
      'reviews': '180 ulasan',
      'pages': '192 halaman',
      'year': '2023',
      'synopsis': 'Kelanjutan perjalanan kelompok Topi Jerami menghadapi musuh-musuh tangguh di East Blue demi menggapai impian besar.'
    },
    {
      'title': 'Psikologi Pendidikan',
      'price': 'Rp 99.000',
      'image': 'assets/images/psikologi.jpeg',
      'author': 'Dr. M. Ngalim Purwanto',
      'rating': '4.6',
      'reviews': '88 ulasan',
      'pages': '280 halaman',
      'year': '2019',
      'synopsis': 'Buku referensi penting bagi para pendidik untuk memahami teori belajar, perkembangan anak, serta pendekatan psikologis di kelas.'
    },
    {
      'title': 'Flutter',
      'price': 'Rp 90.000',
      'image': 'assets/images/flutter.jpeg',
      'author': 'Tim Developer Indonesia',
      'rating': '4.8',
      'reviews': '160 ulasan',
      'pages': '310 halaman',
      'year': '2022',
      'synopsis': 'Panduan praktis membangun aplikasi multi-platform menggunakan framework Flutter dan bahasa pemrograman Dart.'
    },
    {
      'title': 'Gizi dan Kesehatan Anak',
      'price': 'Rp 101.000',
      'image': 'assets/images/gizi dan kesehatan.jpeg',
      'author': 'Prof. Dr. Soekirman',
      'rating': '4.7',
      'reviews': '72 ulasan',
      'pages': '245 halaman',
      'year': '2020',
      'synopsis': 'Ulasan mendalam mengenai pentingnya pemenuhan nutrisi seimbang untuk pencegahan stunting dan tumbuh kembang optimal anak.'
    },
  ];

  void _toggleBookmark(Map<String, dynamic> product) {
    setState(() {
      int index = bookmarkItems.indexWhere((item) => item['title'] == product['title']);
      if (index >= 0) {
        bookmarkItems.removeAt(index);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${product['title']} dihapus dari bookmark ❌'),
            duration: const Duration(milliseconds: 1200),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        bookmarkItems.add(product);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${product['title']} disimpan ke bookmark! 🔖'),
            duration: const Duration(milliseconds: 1200),
            backgroundColor: const Color(0xff4F46E5),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }

  bool _isBookmarked(Map<String, dynamic> product) {
    return bookmarkItems.any((item) => item['title'] == product['title']);
  }

  void _updateProfile(String newName, String newEmail, String newPhone, String newAddress) {
    setState(() {
      userProfile['name'] = newName;
      userProfile['email'] = newEmail;
      userProfile['phone'] = newPhone;
      userProfile['address'] = newAddress;
    });
  }

  void _addToCart(String title, String price, String image) {
    setState(() {
      int index = cartItems.indexWhere((item) => item['title'] == title);
      if (index >= 0) {
        cartItems[index]['quantity'] = (cartItems[index]['quantity'] as int) + 1;
      } else {
        cartItems.add({
          'title': title,
          'price': price,
          'image': image,
          'quantity': 1,
          'isSelected': true,
        });
      }

      notificationList.insert(0, {
        'title': 'Berhasil Masuk Keranjang',
        'message': '$title telah ditambahkan ke keranjang belanja Anda.',
        'time': 'Baru saja',
        'type': 'cart',
      });

      unreadNotificationsCount++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title berhasil dimasukkan ke keranjang! 📚'),
        duration: const Duration(milliseconds: 1500),
        backgroundColor: const Color(0xff4F46E5),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _processDirectCheckout(Map<String, dynamic> product) {
    _showDirectCheckoutDialog(context, product, userProfile['name']!, userProfile['address']!);
  }

  void _showDirectCheckoutDialog(BuildContext context, Map<String, dynamic> product, String defaultName, String defaultAddress) {
    String selectedPaymentMethod = 'Transfer Bank';
    final TextEditingController nameController = TextEditingController(text: defaultName);
    final TextEditingController addressController = TextEditingController(text: defaultAddress);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Konfirmasi Pembelian Langsung', style: TextStyle(fontWeight: FontWeight.bold)),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Produk: ${product['title']}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xff4F46E5))),
                    Text('Harga: ${product['price']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Divider(height: 20),
                    const Text('Nama Penerima:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: const Icon(Icons.person_outline, color: Color(0xff4F46E5)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Alamat Pengiriman:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: addressController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: const Icon(Icons.location_on_outlined, color: Color(0xff4F46E5)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Metode Pembayaran:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    RadioListTile<String>(
                      title: const Text('Transfer Bank', style: TextStyle(fontSize: 13)),
                      value: 'Transfer Bank',
                      groupValue: selectedPaymentMethod,
                      onChanged: (v) => setStateDialog(() => selectedPaymentMethod = v!),
                    ),
                    RadioListTile<String>(
                      title: const Text('E-Wallet (GoPay/OVO)', style: TextStyle(fontSize: 13)),
                      value: 'E-Wallet',
                      groupValue: selectedPaymentMethod,
                      onChanged: (v) => setStateDialog(() => selectedPaymentMethod = v!),
                    ),
                    RadioListTile<String>(
                      title: const Text('COD (Bayar di Tempat)', style: TextStyle(fontSize: 13)),
                      value: 'COD',
                      groupValue: selectedPaymentMethod,
                      onChanged: (v) => setStateDialog(() => selectedPaymentMethod = v!),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal', style: TextStyle(color: Colors.grey))),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff4F46E5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                if (nameController.text.trim().isEmpty || addressController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Nama dan Alamat pengiriman tidak boleh kosong!'), backgroundColor: Colors.redAccent),
                  );
                  return;
                }
                Navigator.pop(context);

                setState(() {
                  String newId = 'INV-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';
                  orderList.insert(0, {
                    'orderId': newId,
                    'book': "${product['title']} (1x)",
                    'status': 'Sedang Dikemas',
                    'date': '26 Juli 2026',
                    'payment': selectedPaymentMethod,
                    'shippingName': nameController.text,
                    'shippingAddress': addressController.text,
                    'shippingStatus': 'Kurir sedang menyiapkan penjemputan paket',
                  });

                  notificationList.insert(0, {
                    'title': 'Pembayaran Berhasil / Pesanan Dikemas',
                    'message': 'Pesanan $newId via $selectedPaymentMethod sedang disiapkan untuk dikirim.',
                    'time': 'Baru saja',
                    'type': 'order',
                  });

                  unreadNotificationsCount++;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pembelian berhasil! Pesanan sedang diproses. 📦"), backgroundColor: Colors.green),
                );
              },
              child: const Text('Bayar Sekarang', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _processCheckout(String selectedPayment, String shippingName, String shippingAddress) {
    setState(() {
      String newId = 'INV-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';
      List<Map<String, dynamic>> itemsToCheckout = cartItems.where((item) => item['isSelected'] == true).toList();

      for (var item in itemsToCheckout) {
        orderList.insert(0, {
          'orderId': newId,
          'book': "${item['title']} (${item['quantity']}x)",
          'status': 'Sedang Dikemas',
          'date': '26 Juli 2026',
          'payment': selectedPayment,
          'shippingName': shippingName,
          'shippingAddress': shippingAddress,
          'shippingStatus': 'Kurir sedang menyiapkan penjemputan paket',
        });
      }

      notificationList.insert(0, {
        'title': 'Pembayaran Berhasil / Pesanan Dikemas',
        'message': 'Pesanan $newId via $selectedPayment sedang disiapkan untuk dikirim.',
        'time': 'Baru saja',
        'type': 'order',
      });

      unreadNotificationsCount++;
      cartItems.removeWhere((item) => item['isSelected'] == true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(
        cartItems: cartItems,
        orderList: orderList,
        bookProducts: bookProducts,
        bookmarkItems: bookmarkItems,
        onAddToCart: _addToCart,
        onBuyNow: _processDirectCheckout,
        onToggleBookmark: _toggleBookmark,
        isBookmarked: _isBookmarked,
      ),
      CategoryTabScreen(
        cartItems: cartItems,
        bookProducts: bookProducts,
        bookmarkItems: bookmarkItems,
        onAddToCart: _addToCart,
        onBuyNow: _processDirectCheckout,
        onToggleBookmark: _toggleBookmark,
        isBookmarked: _isBookmarked,
      ),
      CartPage(
        cartItems: cartItems,
        defaultName: userProfile['name']!,
        defaultAddress: userProfile['address']!,
        onCheckout: _processCheckout,
      ),
      NotificationPage(
        notificationList: notificationList,
        onNotificationOpened: () {
          setState(() {
            unreadNotificationsCount = 0;
          });
        },
      ),
      ProfilePage(
        userProfile: userProfile,
        onUpdateProfile: _updateProfile,
        orderList: orderList,
      ),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, -3)),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
                if (index == 3) {
                  unreadNotificationsCount = 0;
                }
              });
            },
            selectedItemColor: const Color(0xff4F46E5),
            unselectedItemColor: Colors.grey.shade400,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0,
            selectedFontSize: 12,
            unselectedFontSize: 11,
            items: [
              const BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
              const BottomNavigationBarItem(icon: Icon(Icons.category_rounded), label: 'Kategori'),
              BottomNavigationBarItem(
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(Icons.shopping_cart_rounded),
                    if (cartItems.isNotEmpty)
                      Positioned(
                        right: -6,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.amber,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${cartItems.fold(0, (sum, item) => sum + ((item['quantity'] as int?) ?? 1))}',
                            style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                  ],
                ),
                label: 'Keranjang',
              ),
              BottomNavigationBarItem(
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(Icons.notifications_rounded),
                    if (unreadNotificationsCount > 0)
                      Positioned(
                        right: -4,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.redAccent,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$unreadNotificationsCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                label: 'Notif',
              ),
              const BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profil'),
            ],
          ),
        ),
      ),
    );
  }
}