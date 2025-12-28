import 'package:flutter/material.dart';
import 'umrah_hotel_detail_page.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class UmrahHotelsPage extends StatelessWidget {
  const UmrahHotelsPage({super.key});

  @override
  Widget build(BuildContext context) {final List<Map<String, dynamic>> hotels = [
    {
      "name": "Makkah Grand Hotel",
      "rating": 4.9,
      "distance": "0.2 km from Haram",
      "price": "PKR 30,000/night",
      "image": "assets/hotels/makkah_grand.jpg",
      "latitude": 21.4225,
      "longitude": 39.8250,
    },
    {
      "name": "Al Safwa Hotel",
      "rating": 4.7,
      "distance": "0.5 km from Haram",
      "price": "PKR 25,000/night",
      "image": "assets/hotels/alsafwa.jpg",
      "latitude": 21.4230,
      "longitude": 39.8260,
    },
    {
      "name": "Makkah Tower Hotel",
      "rating": 4.5,
      "distance": "0.8 km from Haram",
      "price": "PKR 22,000/night",
      "image": "assets/hotels/makkah_tower.jpg",
      "latitude": 21.4240,
      "longitude": 39.8270,
    },
    {
      "name": "Hilton Suites Makkah",
      "rating": 4.8,
      "distance": "0.3 km from Haram",
      "price": "PKR 28,000/night",
      "image": "assets/hotels/hilton_suites.jpg",
      "latitude": 21.4220,
      "longitude": 39.8240,
    },
    {
      "name": "Swissotel Makkah",
      "rating": 4.6,
      "distance": "0.4 km from Haram",
      "price": "PKR 27,000/night",
      "image": "assets/hotels/swissotel.jpg",
      "latitude": 21.4215,
      "longitude": 39.8235,
    },
    {
      "name": "Pullman ZamZam Makkah",
      "rating": 4.4,
      "distance": "0.6 km from Haram",
      "price": "PKR 24,000/night",
      "image": "assets/hotels/pullman_zamzam.jpg",
      "latitude": 21.4205,
      "longitude": 39.8220,
    },
  ];


  // Sort hotels by rating high -> low
    hotels.sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: const Text("Hotels"),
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
                    builder: (_) => UmrahHotelDetailPage(
                      hotelName: hotel['name'],
                      rating: hotel['rating'],
                      distance: hotel['distance'],
                      price: hotel['price'],
                      image: hotel['image'],
                      location: LatLng(hotel['latitude'], hotel['longitude']),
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
