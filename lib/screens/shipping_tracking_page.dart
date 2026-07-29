import 'package:flutter/material.dart';

class ShippingTrackingPage extends StatelessWidget {
  final List<Map<String, String>> orderList;
  const ShippingTrackingPage({super.key, required this.orderList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lacak Pengiriman', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orderList.length,
        itemBuilder: (context, index) {
          final order = orderList[index];
          return Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xff4F46E5).withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Icons.local_shipping_rounded, color: Color(0xff4F46E5)),
              ),
              title: Text(order['book']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("\nPenerima: ${order['shippingName']}\nTujuan: ${order['shippingAddress']}\nInfo: ${order['shippingStatus']}", style: const TextStyle(fontSize: 12)),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}