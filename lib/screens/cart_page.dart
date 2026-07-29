import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final String defaultName;
  final String defaultAddress;
  final Function(String, String, String) onCheckout;

  const CartPage({
    super.key,
    required this.cartItems,
    required this.defaultName,
    required this.defaultAddress,
    required this.onCheckout,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  String selectedPaymentMethod = 'Transfer Bank';
  late TextEditingController nameController;
  late TextEditingController addressController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.defaultName);
    addressController = TextEditingController(text: widget.defaultAddress);
  }

  @override
  void didUpdateWidget(covariant CartPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.defaultName != widget.defaultName) {
      nameController.text = widget.defaultName;
    }
    if (oldWidget.defaultAddress != widget.defaultAddress) {
      addressController.text = widget.defaultAddress;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    super.dispose();
  }

  int getTotalHarga() {
    int total = 0;
    for (var item in widget.cartItems) {
      if (item['isSelected'] == true) {
        String hargaStr = item['price']!.replaceAll('Rp', '').replaceAll('.', '').replaceAll(' ', '');
        int harga = int.tryParse(hargaStr) ?? 0;
        int qty = item['quantity'] ?? 1;
        total += harga * qty;
      }
    }
    return total;
  }

  void _deleteSelectedItems() {
    setState(() {
      widget.cartItems.removeWhere((item) => item['isSelected'] == true);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produk terpilih berhasil dihapus 🗑️'), backgroundColor: Colors.redAccent, behavior: SnackBarBehavior.floating),
    );
  }

  void _showCheckoutDialog(BuildContext context) {
    bool hasSelected = widget.cartItems.any((item) => item['isSelected'] == true);
    if (!hasSelected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih minimal 1 produk untuk checkout!'), backgroundColor: Colors.redAccent, behavior: SnackBarBehavior.floating),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Konfirmasi Checkout', style: TextStyle(fontWeight: FontWeight.bold)),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    const SnackBar(content: Text('Nama dan Alamat tidak boleh kosong!'), backgroundColor: Colors.redAccent),
                  );
                  return;
                }
                Navigator.pop(context);
                widget.onCheckout(selectedPaymentMethod, nameController.text, addressController.text);
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Checkout berhasil! Pesanan diproses. 📦"), backgroundColor: Colors.green),
                );
              },
              child: const Text('Bayar Sekarang', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isAllSelected = widget.cartItems.isNotEmpty && widget.cartItems.every((item) => item['isSelected'] == true);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang Belanja 🛒", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff4F46E5),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          if (widget.cartItems.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              tooltip: 'Hapus yang dipilih',
              onPressed: _deleteSelectedItems,
            ),
        ],
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 70, color: Colors.grey),
            SizedBox(height: 12),
            Text("Keranjang kamu masih kosong. Yuk belanja!", style: TextStyle(color: Colors.grey, fontSize: 14)),
          ],
        ),
      )
          : Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Checkbox(
                  value: isAllSelected,
                  activeColor: const Color(0xff4F46E5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  onChanged: (bool? value) {
                    setState(() {
                      for (var item in widget.cartItems) {
                        item['isSelected'] = value ?? false;
                      }
                    });
                  },
                ),
                const Text('Pilih Semua', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Checkbox(
                          value: item['isSelected'] ?? false,
                          activeColor: const Color(0xff4F46E5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          onChanged: (bool? value) {
                            setState(() {
                              item['isSelected'] = value ?? false;
                            });
                          },
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(item['image']!, width: 55, height: 55, fit: BoxFit.cover, errorBuilder: (_,__,___) => const Icon(Icons.book, color: Color(0xff4F46E5))),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Text(item['price']!, style: const TextStyle(color: Color(0xff4F46E5), fontWeight: FontWeight.bold, fontSize: 13)),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline_rounded, size: 20, color: Colors.grey),
                              onPressed: () => setState(() {
                                if (item['quantity'] > 1) {
                                  item['quantity']--;
                                } else {
                                  widget.cartItems.removeAt(index);
                                }
                              }),
                            ),
                            Text('${item['quantity'] ?? 1}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline_rounded, size: 20, color: Color(0xff4F46E5)),
                              onPressed: () => setState(() => item['quantity']++),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Total Terpilih", style: TextStyle(color: Colors.grey, fontSize: 11)),
                Text("Rp ${getTotalHarga()}", style: const TextStyle(fontSize: 16, color: Color(0xff4F46E5), fontWeight: FontWeight.bold)),
              ],
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff4F46E5),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: widget.cartItems.isEmpty ? null : () => _showCheckoutDialog(context),
              child: const Text("Checkout", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}