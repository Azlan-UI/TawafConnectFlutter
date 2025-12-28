import 'package:flutter/material.dart';

class HajjBookingsPage extends StatelessWidget {
  const HajjBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> bookings = [
      {
        "package": "12-14 DAYS HAJJ PACKAGE 4",
        "dates": "10 Jan 2026 - 23 Jan 2026",
        "status": "Confirmed",
        "price": "PKR 300,000",
      },
      {
        "package": "17-19 DAYS HAJJ PACKAGE 3",
        "dates": "12 Jan 2026 - 28 Jan 2026",
        "status": "Pending",
        "price": "PKR 350,000",
      },
      {
        "package": "22-25 DAYS HAJJ PACKAGE 2",
        "dates": "15 Jan 2026 - 10 Feb 2026",
        "status": "Cancelled",
        "price": "PKR 400,000",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFD7E9B9), // mustard
      appBar: AppBar(
        title: const Text("My Bookings"),
        backgroundColor: Colors.green.shade700, // light green
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];
          Color statusColor;
          switch (booking["status"]) {
            case "Confirmed":
              statusColor = Colors.green;
              break;
            case "Pending":
              statusColor = Colors.orange;
              break;
            case "Cancelled":
              statusColor = Colors.red;
              break;
            default:
              statusColor = Colors.grey;
          }

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                booking["package"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking["dates"],
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Price: ${booking["price"]}",
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Status: ${booking["status"]}",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: statusColor),
                    ),
                  ],
                ),
              ),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8CBF26),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("View Details"),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text(booking["package"]),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Dates: ${booking["dates"]}"),
                            const SizedBox(height: 8),
                            Text("Price: ${booking["price"]}"),
                            const SizedBox(height: 8),
                            Text("Status: ${booking["status"]}"),
                          ],
                        ),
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
            ),
          );
        },
      ),
    );
  }
}
