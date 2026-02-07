import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../node_class.dart';

class MapView extends StatelessWidget {
  final NoteModel note;
  const MapView({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final lat = note.latitude ?? 0;
    final lng = note.longitude ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Note Location')),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(lat, lng),
          zoom: 15,
        ),
        markers: {
          Marker(markerId: const MarkerId('noteLocation'), position: LatLng(lat, lng))
        },
      ),
    );
  }
}

