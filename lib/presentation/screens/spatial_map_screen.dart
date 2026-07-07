import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class SpatialMapScreen extends StatelessWidget {
  const SpatialMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("OSM Spatial Search Grid"),
        backgroundColor: Colors.red.shade800,
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(33.6844, 73.0479),
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.smart_blood_network', // FIXED: Blocks access blocked error from OSM policy
          ),
          const MarkerLayer(
            markers: [
              Marker(
                point: LatLng(33.6844, 73.0479),
                width: 40,
                height: 40,
                child: Icon(Icons.location_on, color: Colors.red, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}