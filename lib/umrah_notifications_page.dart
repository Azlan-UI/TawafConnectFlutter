import 'package:flutter/material.dart';

class UmrahNotificationsPage extends StatefulWidget {
  const UmrahNotificationsPage({super.key});

  @override
  State<UmrahNotificationsPage> createState() => _UmrahNotificationsPageState();
}

class _UmrahNotificationsPageState extends State<UmrahNotificationsPage> {
  // Sample notifications list
  final List<Map<String, String>> notifications = [
    {
      "title": "Prayer Time Alert",
      "description": "Fajr prayer starts at 05:10 AM",
      "time": "05:00 AM",
      "type": "prayer"
    },
    {
      "title": "Booking Confirmed",
      "description": "Your Umrah package 12-14 Days has been confirmed.",
      "time": "Yesterday, 10:30 AM",
      "type": "booking"
    },
    {
      "title": "Group Movement",
      "description": "Your group will depart to Mina in 30 minutes.",
      "time": "Today, 08:30 AM",
      "type": "alert"
    },
    {
      "title": "Booking Reminder",
      "description": "Don't forget to carry your ID and passport tomorrow.",
      "time": "Today, 09:00 PM",
      "type": "booking"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.green.shade700,
      ),
      body: notifications.isEmpty
          ? const Center(
        child: Text(
          "No notifications yet",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Dismissible(
            key: Key(notif["title"]! + index.toString()),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              setState(() {
                notifications.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notification dismissed")),
              );
            },
            background: Container(
              color: Colors.red.shade400,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: getNotifColor(notif["type"]!),
                  child: getNotifIcon(notif["type"]!),
                ),
                title: Text(
                  notif["title"]!,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(notif["description"]!),
                    const SizedBox(height: 4),
                    Text(
                      notif["time"]!,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black45),
                    ),
                  ],
                ),
                isThreeLine: true,
              ),
            ),
          );
        },
      ),
    );
  }

  // Choose icon based on notification type
  Widget getNotifIcon(String type) {
    switch (type) {
      case "prayer":
        return const Icon(Icons.access_time, color: Colors.white, size: 20);
      case "booking":
        return const Icon(Icons.card_travel, color: Colors.white, size: 20);
      case "alert":
        return const Icon(Icons.notifications_active, color: Colors.white, size: 20);
      default:
        return const Icon(Icons.info, color: Colors.white, size: 20);
    }
  }

  // Choose color based on notification type
  Color getNotifColor(String type) {
    switch (type) {
      case "prayer":
        return Colors.orange.shade400;
      case "booking":
        return Colors.green.shade400;
      case "alert":
        return Colors.red.shade400;
      default:
        return Colors.grey.shade400;
    }
  }
}
