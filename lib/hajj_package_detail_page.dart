import 'package:flutter/material.dart';

class HajjPackageDetailPage extends StatelessWidget {
  final String title;
  final String duration;
  final String price;
  final String description;

  const HajjPackageDetailPage({
    super.key,
    required this.title,
    required this.duration,
    required this.price,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.green.shade600;   // Light Green
    final accentColor = Colors.amber.shade700;    // Mustard

    return Scaffold(
      backgroundColor: const Color(0xFFD7E9B9), // Mustard/light background
      appBar: AppBar(
        title: const Text('Package Details'),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- TITLE ----------------
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // ---------------- DURATION & PRICE ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(duration),
                  backgroundColor: primaryColor.withOpacity(0.2),
                ),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ---------------- DESCRIPTION ----------------
            Text(
              description,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),

            const SizedBox(height: 20),

            // ---------------- INCLUDED HOTELS ----------------
            const Text(
              'Included Hotels:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Hotel A, Hotel B, Hotel C',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 16),

            // ---------------- ZIYARAT ----------------
            const Text(
              'Ziyarat Included:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Mina, Arafat, Muzdalifah, Jamarat, Masjid-e-Nabawi visit',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 16),

            // ---------------- TRANSPORT ----------------
            const Text(
              'Transport Details:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Air-conditioned buses provided for all group travel.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 20),

            // ---------------- BOOK NOW BUTTON ----------------
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Add your booking logic here
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Booking functionality coming soon!')),
                  );
                },
                child: Text(
                  'Book Now',
                  style: TextStyle(fontSize: 16, color: accentColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
