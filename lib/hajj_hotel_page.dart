import 'package:flutter/material.dart';
import 'hajj_hotel_detail_page.dart'; // Create this page similar to UmrahHotelDetailPage

class HajjHotelsPage extends StatelessWidget {
  const HajjHotelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> hotels = [
      {
        "name": "Makkah Clock Royal Tower",
        "rating": 4.9,
        "distance": "0.2 km from Haram",
        "price": "PKR 40,000/night",
        "image": "assets/hotels/alsafwa.jpg",
      },
      {
        "name": "Swissotel Makkah",
        "rating": 4.8,
        "distance": "0.3 km from Haram",
        "price": "PKR 38,000/night",
        "image": "assets/hotels/swissotel.jpg",
      },
      {
        "name": "Hilton Suites Makkah",
        "rating": 4.7,
        "distance": "0.4 km from Haram",
        "price": "PKR 36,000/night",
        "image": "assets/hotels/hilton_suites.jpg",
      },
      {
        "name": "Pullman ZamZam Makkah",
        "rating": 4.6,
        "distance": "0.5 km from Haram",
        "price": "PKR 34,000/night",
        "image": "assets/hotels/pullman_zamzam.jpg",
      },
      {
        "name": "Makkah Tower Hotel",
        "rating": 4.5,
        "distance": "0.6 km from Haram",
        "price": "PKR 32,000/night",
        "image": "assets/hotels/makkah_tower.jpg",
      },
      {
        "name": "Dar Al Tawhid Intercontinental",
        "rating": 4.4,
        "distance": "0.3 km from Haram",
        "price": "PKR 35,000/night",
        "image": "assets/hotels/makkah_grand.jpg",
      },
    ];

    // Sort hotels by rating high -> low
    hotels.sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));

    return Scaffold(
        backgroundColor: const Color(0xFFD7E9B9),
      appBar: AppBar(
        title: const Text("Hajj Hotels"),
        backgroundColor: Colors.green.shade700,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: hotels.length,
        itemBuilder: (context, index) {
          final hotel = hotels[index];
          return Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                hotel['name'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(hotel['rating'].toString()),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(hotel['distance']),
                    const SizedBox(height: 4),
                    Text(
                      hotel['price'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HajjHotelDetailPage(
                      hotelName: hotel['name'],
                      rating: hotel['rating'],
                      distance: hotel['distance'],
                      price: hotel['price'],
                      image: hotel['image'], // hotel-specific image
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
