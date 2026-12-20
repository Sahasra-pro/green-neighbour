import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../theme.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});
  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _ctrl;
  LatLng _pos = const LatLng(17.3850, 78.4867); // fallback: Hyderabad
  bool _gpsOk = false;
  String _status = 'Locating you...';
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _locate();
  }

  Future<void> _locate() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        setState(() => _status = 'Turn on device location (GPS)');
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        setState(() => _status = 'Location permission denied');
        return;
      }
      final p = await Geolocator.getCurrentPosition();
      _pos = LatLng(p.latitude, p.longitude);
      _gpsOk = true;
      _buildMarkers();
      _ctrl?.animateCamera(CameraUpdate.newLatLngZoom(_pos, 15));
      setState(() => _status = 'Live GPS location found');
    } catch (e) {
      setState(() => _status = 'Could not get location: $e');
    }
  }

  // Demo hotspots placed around the user's real position
  void _buildMarkers() {
    const offsets = [
      [0.004, 0.003, 'Overflowing bin', 0.0],
      [-0.003, 0.005, 'Illegal dumping', 0.0],
      [0.002, -0.005, 'Resolved: Garbage cleared', 120.0],
      [-0.005, -0.002, 'Drain blockage', 30.0],
      [0.006, -0.001, 'In progress: Street sweeping', 45.0],
    ];
    _markers = {
      for (var i = 0; i < offsets.length; i++)
        Marker(
          markerId: MarkerId('h$i'),
          position: LatLng(
            _pos.latitude + (offsets[i][0] as double),
            _pos.longitude + (offsets[i][1] as double),
          ),
          infoWindow: InfoWindow(title: offsets[i][2] as String),
          icon: BitmapDescriptor.defaultMarkerWithHue(offsets[i][3] as double),
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: GoogleMap(
            initialCameraPosition: CameraPosition(target: _pos, zoom: 14),
            onMapCreated: (c) {
              _ctrl = c;
              if (_gpsOk) c.animateCamera(CameraUpdate.newLatLngZoom(_pos, 15));
            },
            myLocationEnabled: _gpsOk,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            markers: _markers,
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 6),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  _gpsOk ? Icons.gps_fixed : Icons.gps_not_fixed,
                  color: _gpsOk ? AppColors.green : Colors.orange,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _status,
                    style: const TextStyle(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (!_gpsOk)
                  TextButton(onPressed: _locate, child: const Text('Retry')),
              ],
            ),
          ),
        ),
        Positioned(
          right: 14,
          bottom: 20,
          child: FloatingActionButton(
            backgroundColor: AppColors.lime,
            foregroundColor: AppColors.dark,
            onPressed: _gpsOk
                ? () =>
                      _ctrl?.animateCamera(CameraUpdate.newLatLngZoom(_pos, 16))
                : _locate,
            child: const Icon(Icons.my_location),
          ),
        ),
      ],
    );
  }
}
