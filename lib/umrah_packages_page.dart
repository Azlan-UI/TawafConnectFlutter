import 'package:flutter/material.dart';
import 'umrah_package_detail_page.dart';

class UmrahPackagesPage extends StatelessWidget {
  const UmrahPackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: const Text("Umrah Packages"),
        backgroundColor: Colors.green.shade700,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildPackageCard(
            context,
            title: "14 Days Umrah Package",
            duration: "14 Days",
            price: "PKR 450,000",
            description: "Economy package with basic hotels",
          ),
          buildPackageCard(
            context,
            title: "21 Days Umrah Package",
            duration: "21 Days",
            price: "PKR 650,000",
            description: "Standard package with better hotels",
          ),
          buildPackageCard(
            context,
            title: "30 Days Umrah Package",
            duration: "30 Days",
            price: "PKR 900,000",
            description: "Premium package with luxury hotels",
          ),

          // Added 6 more packages
          buildPackageCard(
            context,
            title: "10 Days Umrah Package",
            duration: "10 Days",
            price: "PKR 350,000",
            description: "Short package with comfortable hotels",
          ),
          buildPackageCard(
            context,
            title: "7 Days Umrah Package",
            duration: "7 Days",
            price: "PKR 250,000",
            description: "Quick package with essential services",
          ),
          buildPackageCard(
            context,
            title: "15 Days Umrah Package",
            duration: "15 Days",
            price: "PKR 500,000",
            description: "Economy package with guided tours",
          ),
          buildPackageCard(
            context,
            title: "20 Days Umrah Package",
            duration: "20 Days",
            price: "PKR 700,000",
            description: "Standard package with family-friendly hotels",
          ),
          buildPackageCard(
            context,
            title: "25 Days Umrah Package",
            duration: "25 Days",
            price: "PKR 850,000",
            description: "Premium package with luxury hotels and transport",
          ),
          buildPackageCard(
            context,
            title: "35 Days Umrah Package",
            duration: "35 Days",
            price: "PKR 1,100,000",
            description: "Extended premium package with VIP services",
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
                  backgroundColor: Colors.green.shade100,
                ),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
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
                  backgroundColor: Colors.green.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => UmrahPackageDetailPage(
                        title: title,
                        duration: duration,
                        price: price,
                        description: description,
                      ),
                    ),
                  );
                },
                child: const Text("View Details"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
