import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  final List<Map<String, String>> notificationList;
  final VoidCallback onNotificationOpened;

  const NotificationPage({
    super.key,
    required this.notificationList,
    required this.onNotificationOpened,
  });

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onNotificationOpened();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi 🔔', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff4F46E5),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: widget.notificationList.isEmpty
          ? const Center(
        child: Text(
          'Belum ada notifikasi.',
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: widget.notificationList.length,
        itemBuilder: (context, index) {
          final notif = widget.notificationList[index];
          return Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xff4F46E5).withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Icons.notifications_active_rounded, color: Color(0xff4F46E5)),
              ),
              title: Text(notif['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text("${notif['message']}\n${notif['time']}", style: const TextStyle(fontSize: 12)),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}