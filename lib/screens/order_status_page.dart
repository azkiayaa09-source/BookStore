import 'package:flutter/material.dart';

class OrderStatusPage extends StatelessWidget {
  final List<Map<String, String>> orderList;
  const OrderStatusPage({super.key, required this.orderList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Status Pesanan', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xff4F46E5), foregroundColor: Colors.white),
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
              title: Text(order['book']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("\nID: ${order['orderId']}\nPenerima: ${order['shippingName'] ?? '-'}\nAlamat: ${order['shippingAddress'] ?? '-'}\nStatus: ${order['status']} (${order['date']})", style: const TextStyle(fontSize: 12)),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}