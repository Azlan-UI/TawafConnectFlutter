import 'package:flutter/material.dart';
import 'umrah_package_detail_page.dart';

class UmrahBookingsPage extends StatefulWidget {
  const UmrahBookingsPage({super.key});

  @override
  State<UmrahBookingsPage> createState() => _UmrahBookingsPageState();
}

class _UmrahBookingsPageState extends State<UmrahBookingsPage> {
  // Booked packages
  final List<Map<String, String>> bookings = [
    {
      "package": "12-14 Days Umrah Package 4",
      "status": "Confirmed",
      "dates": "01 Jan 2026 - 14 Jan 2026",
    },
    {
      "package": "17-19 Days Umrah Package 3",
      "status": "Pending",
      "dates": "15 Feb 2026 - 03 Mar 2026",
    },
    {
      "package": "22-25 Days Umrah Package 2",
      "status": "Cancelled",
      "dates": "05 Apr 2026 - 30 Apr 2026",
    },
  ];

  // Package details
  final Map<String, Map<String, String>> packageDetails = {
    "12-14 Days Umrah Package 4": {
      "duration": "14 Days",
      "price": "PKR 450,000",
      "description": "Economy package with basic hotels",
    },
    "17-19 Days Umrah Package 3": {
      "duration": "19 Days",
      "price": "PKR 650,000",
      "description": "Standard package with better hotels",
    },
    "22-25 Days Umrah Package 2": {
      "duration": "25 Days",
      "price": "PKR 900,000",
      "description": "Premium package with luxury hotels",
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: const Text("My Bookings"),
        backgroundColor: Colors.green.shade700,
      ),
      body: bookings.isEmpty
          ? const Center(
        child: Text(
          "No bookings yet",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];
          final details = packageDetails[booking["package"]!]!;

          return Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    booking["package"]!,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today,
                          size: 18, color: Colors.black54),
                      const SizedBox(width: 6),
                      Text(
                        booking["dates"]!,
                        style: const TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.info,
                          size: 18, color: Colors.black54),
                      const SizedBox(width: 6),
                      Text(
                        booking["status"]!,
                        style: TextStyle(
                          color: getStatusColor(booking["status"]!),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // --- VIEW DETAILS BUTTON NAVIGATES TO PACKAGE DETAIL ---
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UmrahPackageDetailPage(
                                title: booking["package"]!,
                                duration: details["duration"]!,
                                price: details["price"]!,
                                description: details["description"]!,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("View Details"),
                      ),
                      const SizedBox(width: 12),
                      if (booking["status"] != "Cancelled")
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              bookings[index]["status"] = "Cancelled";
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "${booking["package"]} has been cancelled"),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade400,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text("Cancel"),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Color based on booking status
  Color getStatusColor(String status) {
    switch (status) {
      case "Confirmed":
        return Colors.green;
      case "Pending":
        return Colors.orange;
      case "Cancelled":
        return Colors.red;
      default:
        return Colors.black54;
    }
  }
}
