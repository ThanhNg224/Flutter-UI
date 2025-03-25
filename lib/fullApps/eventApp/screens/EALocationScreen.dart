import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EALocationScreen extends StatefulWidget {
  const EALocationScreen({Key? key}) : super(key: key);

  @override
  _EALocationScreenState createState() => _EALocationScreenState();
}

class _EALocationScreenState extends State<EALocationScreen> {
  late final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();
  // late GoogleMapController mapController;
  // final Set<Marker> _markers = {};

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );

  static const CameraPosition _kCompany = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(20.99442886302791, 105.79471085111358),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414
     );

  // @override
  // void initState() {
  //   super.initState();
  //   _markers.add(
  //     const Marker(
  //       markerId: MarkerId('id-1'),
  //       position: LatLng(37.42796133580664, -122.085749655962),
  //       infoWindow: InfoWindow(
  //         title: 'Google',
  //         snippet: 'Googleplex',
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _kGooglePlex,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
        // onMapCreated: (controller) => mapController = controller,
        // markers: _markers,
        compassEnabled: true,
        zoomGesturesEnabled: true,//
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goToTheLake,
        label: const Text('Go Home!'),
        icon: const Icon(Icons.directions_car_rounded),
      ),
    );
  }

  Future<void> _goToTheLake() async {
    final GoogleMapController controller = await _controller.future;
    await controller.animateCamera(CameraUpdate.newCameraPosition(_kCompany));
  }
}
