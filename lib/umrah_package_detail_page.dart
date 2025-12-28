import 'package:flutter/material.dart';

class UmrahPackageDetailPage extends StatelessWidget {
  final String title;
  final String duration;
  final String price;
  final String description;

  const UmrahPackageDetailPage({
    super.key,
    required this.title,
    required this.duration,
    required this.price,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: const Text("Package Details"),
        backgroundColor: Colors.green.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Chip(label: Text(duration)),
                const SizedBox(width: 10),
                Chip(label: Text(price)),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Package Overview",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(description),

            const SizedBox(height: 20),

            const Text(
              "Included Services",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text("• Hotel accommodation\n"
                "• Transport between holy sites\n"
                "• Guided Umrah rituals\n"
                "• Ziyarat tours"),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Booking feature coming soon"),
                    ),
                  );
                },
                child: const Text(
                  "Book Now",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
