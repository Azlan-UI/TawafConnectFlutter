import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class UmrahHotelDetailPage extends StatefulWidget {
  final String hotelName;
  final double rating;
  final String distance;
  final String price;
  final String image;
  final LatLng location;

  const UmrahHotelDetailPage({
    super.key,
    required this.hotelName,
    required this.rating,
    required this.distance,
    required this.price,
    required this.image,
    required this.location,
  });

  @override
  State<UmrahHotelDetailPage> createState() => _UmrahHotelDetailPageState();
}

class _UmrahHotelDetailPageState extends State<UmrahHotelDetailPage> {
  GoogleMapController? _mapController;

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: Text(widget.hotelName),
        backgroundColor: Colors.green.shade700,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(widget.image, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.hotelName,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(widget.rating.toString()),
                      const SizedBox(width: 16),
                      const Icon(Icons.location_on,
                          color: Colors.green, size: 20),
                      const SizedBox(width: 4),
                      Text(widget.distance),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(widget.price,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green)),
                  const SizedBox(height: 16),

                  SizedBox(
                    height: 200,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: GoogleMap(
                        initialCameraPosition: CameraPosition(
                            target: widget.location, zoom: 15),
                        onMapCreated: _onMapCreated,
                        markers: {
                          Marker(
                            markerId: const MarkerId("hotel"),
                            position: widget.location,
                            infoWindow:
                            InfoWindow(title: widget.hotelName),
                          ),
                        },
                        zoomControlsEnabled: false,
                        mapToolbarEnabled: false,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  const Text("Included in Packages:",
                      style:
                      TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  const Text("- 12-14 Days Umrah Package 4"),
                  const Text("- 17-19 Days Umrah Package 3"),
                  const Text("- 22-25 Days Umrah Package 2"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
