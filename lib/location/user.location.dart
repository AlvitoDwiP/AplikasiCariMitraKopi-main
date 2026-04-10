import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:server_coba/location/location.dart';

class MyLocation extends StatefulWidget {
  const MyLocation({Key? key}) : super(key: key);

  @override
  State<MyLocation> createState() => _MyLocationState();
}

class _MyLocationState extends State<MyLocation> {
  late LocationService locationService;
  late Stream<UserLocation> locationStream;
  final MapController mapController = MapController();

  @override
  void initState() {
    super.initState();
    locationService = LocationService();
    locationStream = locationService.locationStream;
    locationService.requestLocationPermission();
  }

  @override
  void dispose() {
    locationService.dispose();
    super.dispose();
  }

  Widget buildLoadingView() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  void zoomIn() {
    mapController.move(
      mapController.camera.center,
      mapController.camera.zoom + 1,
    );
  }

  void zoomOut() {
    mapController.move(
      mapController.camera.center,
      mapController.camera.zoom - 1,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text("Lokasi Kamu"),
      ),
      body: Center(
        child: StreamBuilder<UserLocation>(
          stream: locationStream,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              final userLocation = snapshot.data!;
              final currentLocation = LatLng(
                userLocation.latitude ?? 0.0,
                userLocation.longitude ?? 0.0,
              );
              return Stack(
                children: [
                  FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter: currentLocation,
                      initialZoom: 13.0,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                        subdomains: const ['a', 'b', 'c'],
                      ),
                      MarkerLayer(
                        markers: <Marker>[
                          Marker(
                            width: 100.0,
                            height: 100.0,
                            point: currentLocation,
                            child: const Icon(
                              Icons.circle,
                              color: Colors.brown,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Positioned(
                    bottom: 16.0,
                    right: 16.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        FloatingActionButton(
                          backgroundColor: Colors.brown,
                          onPressed: zoomIn,
                          child: const Icon(Icons.add),
                        ),
                        const SizedBox(height: 10),
                        FloatingActionButton(
                          backgroundColor: Colors.brown,
                          onPressed: zoomOut,
                          child: const Icon(Icons.remove),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              return buildLoadingView();
            }
          },
        ),
      ),
    );
  }
}
