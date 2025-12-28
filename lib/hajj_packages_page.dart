import 'package:flutter/material.dart';
import 'hajj_package_detail_page.dart';

class HajjPackagesPage extends StatelessWidget {
  const HajjPackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.green.shade600;   // Light Green
    final accentColor = Colors.amber.shade700;    // Mustard

    return Scaffold(
      appBar: AppBar(
        title: const Text("Hajj Packages"),
        backgroundColor: primaryColor,
      ),
      backgroundColor: const Color(0xFFD7E9B9), // Mustard/light background
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildPackageCard(
            context,
            title: "12-14 Days Hajj Package",
            duration: "12-14 Days",
            price: "PKR 550,000",
            description: "Economy package with basic hotels",
            primaryColor: primaryColor,
            accentColor: accentColor,
          ),
          buildPackageCard(
            context,
            title: "17-19 Days Hajj Package",
            duration: "17-19 Days",
            price: "PKR 750,000",
            description: "Standard package with better hotels",
            primaryColor: primaryColor,
            accentColor: accentColor,
          ),
          buildPackageCard(
            context,
            title: "22-25 Days Hajj Package",
            duration: "22-25 Days",
            price: "PKR 1,000,000",
            description: "Premium package with luxury hotels",
            primaryColor: primaryColor,
            accentColor: accentColor,
          ),
          buildPackageCard(
            context,
            title: "12-14 Days Hajj Package 1 Non-Azzizia",
            duration: "12-14 Days",
            price: "PKR 600,000",
            description: "Economy package without Azzizia",
            primaryColor: primaryColor,
            accentColor: accentColor,
          ),
          buildPackageCard(
            context,
            title: "12-14 Days Hajj Package 4-C",
            duration: "12-14 Days",
            price: "PKR 650,000",
            description: "Custom package 4-C with better hotels",
            primaryColor: primaryColor,
            accentColor: accentColor,
          ),
          buildPackageCard(
            context,
            title: "23-25 Days Hajj Package 2-C",
            duration: "23-25 Days",
            price: "PKR 1,050,000",
            description: "Premium extended package 2-C",
            primaryColor: primaryColor,
            accentColor: accentColor,
          ),
        ],
      ),
    );
  }

  Widget buildPackageCard(
      BuildContext context, {
        required String title,
        required String duration,
        required String price,
        required String description,
        required Color primaryColor,
        required Color accentColor,
      }) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Package Title
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // Duration & Price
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
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Description
            Text(
              description,
              style: const TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 15),

            // View Details Button
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HajjPackageDetailPage(
                        title: title,
                        duration: duration,
                        price: price,
                        description: description,
                      ),
                    ),
                  );
                },
                child: Text(
                  "View Details",
                  style: TextStyle(color: accentColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
