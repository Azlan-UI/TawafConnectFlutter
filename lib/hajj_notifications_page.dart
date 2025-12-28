import 'package:flutter/material.dart';

class HajjNotificationsPage extends StatelessWidget {
  const HajjNotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        "title": "Hajj 2026 Packages Updated",
        "description": "Check out the latest Hajj 2026 packages with special offers.",
        "date": "2025-12-28",
        "unread": true,
      },
      {
        "title": "Visa Guidelines",
        "description": "New visa guidelines for Hajj pilgrims have been released. Read them carefully.",
        "date": "2025-12-25",
        "unread": false,
      },
      {
        "title": "Hotel Booking Confirmation",
        "description": "Your hotel booking in Makkah has been confirmed successfully.",
        "date": "2025-12-20",
        "unread": true,
      },
      {
        "title": "Transportation Details",
        "description": "Your transport from Jeddah airport to Makkah will be arranged on 10th Jan.",
        "date": "2025-12-18",
        "unread": false,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFD7E9B9), // light mustard
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.green.shade700, // light green
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                radius: 20,
                backgroundColor: notification["unread"]
                    ? const Color(0xFF8CBF26)
                    : Colors.grey.shade400,
                child: Icon(
                  notification["unread"] ? Icons.notifications_active : Icons.notifications,
                  color: Colors.white,
                ),
              ),
              title: Text(
                notification["title"],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: notification["unread"] ? Colors.black : Colors.black54,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  Text(
                    notification["description"],
                    style: TextStyle(
                      fontSize: 14,
                      color: notification["unread"] ? Colors.black87 : Colors.black45,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification["date"],
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // Show notification detail
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text(notification["title"]),
                      content: Text(notification["description"]),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Close"),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
