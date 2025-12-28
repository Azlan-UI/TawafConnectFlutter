import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HajjRoutePage extends StatefulWidget {
  const HajjRoutePage({super.key});

  @override
  State<HajjRoutePage> createState() => _HajjRoutePageState();
}

class _HajjRoutePageState extends State<HajjRoutePage> {
  GoogleMapController? _mapController;

  static const LatLng makkah = LatLng(21.4225, 39.8262);
  static const LatLng mina = LatLng(21.4136, 39.8933);
  static const LatLng arafat = LatLng(21.3550, 39.9843);
  static const LatLng muzdalifah = LatLng(21.3924, 39.9317);

  late final Set<Marker> _markers;
  late final Set<Polyline> _polylines;

  @override
  void initState() {
    super.initState();

    _markers = {
      Marker(markerId: const MarkerId("makkah"), position: makkah),
      Marker(markerId: const MarkerId("mina"), position: mina),
      Marker(markerId: const MarkerId("arafat"), position: arafat),
      Marker(markerId: const MarkerId("muzdalifah"), position: muzdalifah),
    };

    _polylines = {
      Polyline(
        polylineId: const PolylineId("hajj_route"),
        points: [makkah, mina, arafat, muzdalifah, makkah],
        color: Colors.green,
        width: 4,
      ),
    };
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;

    controller.animateCamera(
      CameraUpdate.newLatLngBounds(
         LatLngBounds(
          southwest: LatLng(21.33, 39.80),
          northeast: LatLng(21.45, 40.00),
        ),
        50,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD7E9B9),
      appBar: AppBar(
        title: const Text("Route Planner"),
        backgroundColor: Colors.green.shade700,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: makkah,
                zoom: 11,
              ),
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
                    subtitle: Text("Start of Hajj rituals"),
                  ),
                  ListTile(
                    title: Text("Mina → Arafat"),
                    subtitle: Text("Day of Arafah"),
                  ),
                  ListTile(
                    title: Text("Arafat → Muzdalifah"),
                    subtitle: Text("Night stay"),
                  ),
                  ListTile(
                    title: Text("Return → Makkah"),
                    subtitle: Text("Tawaf & completion"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
