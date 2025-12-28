import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class UmrahRoutePage extends StatefulWidget {
  const UmrahRoutePage({super.key});

  @override
  State<UmrahRoutePage> createState() => _UmrahRoutePageState();
}

class _UmrahRoutePageState extends State<UmrahRoutePage> {
  GoogleMapController? _mapController;

  static const LatLng makkah = LatLng(21.4225, 39.8262);
  static const LatLng mina = LatLng(21.4136, 39.8933);
  static const LatLng arafat = LatLng(21.3550, 39.9843);
  static const LatLng jamiat = LatLng(21.4170, 39.9000);
  static const LatLng ziyarat = LatLng(21.4300, 39.8200);

  late final Set<Marker> _markers;
  late final Set<Polyline> _polylines;

  @override
  void initState() {
    super.initState();

    _markers = {
      Marker(markerId: const MarkerId("makkah"), position: makkah),
      Marker(markerId: const MarkerId("mina"), position: mina),
      Marker(markerId: const MarkerId("arafat"), position: arafat),
      Marker(markerId: const MarkerId("jamiat"), position: jamiat),
      Marker(markerId: const MarkerId("ziyarat"), position: ziyarat),
    };

    _polylines = {
      Polyline(
          polylineId: const PolylineId("umrah_route"),
          points: [makkah, mina, arafat, jamiat, ziyarat, makkah],
          color: Colors.green,
          width: 4),
    };
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;

    controller.animateCamera(CameraUpdate.newLatLngBounds(
      LatLngBounds(
        southwest: const LatLng(21.33, 39.80),
        northeast: const LatLng(21.45, 40.00),
      ),
      50,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: const Text("Umrah Route Planner"),
        backgroundColor: Colors.green.shade700,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: GoogleMap(
              initialCameraPosition:
              const CameraPosition(target: makkah, zoom: 11),
              onMapCreated: _onMapCreated,
              markers: _markers,
              polylines: _polylines,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: ListView(
                children: const [
                  ListTile(
                      title: Text("Makkah → Mina"),
                      subtitle: Text("Start of Umrah rituals")),
                  ListTile(
                      title: Text("Mina → Arafat"),
                      subtitle: Text("Day of Arafah")),
                  ListTile(
                      title: Text("Arafat → Jamarat"),
                      subtitle: Text("Ritual of stoning")),
                  ListTile(
                      title: Text("Jamarat → Ziyarat Sites"),
                      subtitle: Text("Visit holy sites")),
                  ListTile(
                      title: Text("Return → Makkah"),
                      subtitle: Text("Tawaf & completion")),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
