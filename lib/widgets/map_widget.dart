import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapWidget extends StatefulWidget {
  final LatLng initialPosition;
  
  const MapWidget({super.key, required this.initialPosition});

  @override
  _MapWidgetState createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  late GoogleMapController mapController;

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: widget.initialPosition,
        zoom: 14.0,
      ),
      onMapCreated: (controller) {
        setState(() {
          mapController = controller;
        });
      },
      markers: {
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: widget.initialPosition,
        ),
      },
    );
  }
}