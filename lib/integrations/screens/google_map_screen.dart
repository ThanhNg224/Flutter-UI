// import 'package:flutter/cupertino.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nb_utils/nb_utils.dart';
// import 'package:push_notification/main.dart';
import 'package:push_notification/main/utils/AppColors.dart';
import 'package:push_notification/main/utils/AppWidget.dart';
import 'package:push_notification/main/utils/clusteringGoogleMaps/aggregation_setup.dart';
import 'package:push_notification/main/utils/clusteringGoogleMaps/clustering_helper.dart';
import 'package:push_notification/main/utils/clusteringGoogleMaps/lat_lang_geohash.dart';

class GoogleMapScreen extends StatefulWidget {
  static String tag = '/GoogleMapScreen';

  @override
  GoogleMapScreenState createState() => GoogleMapScreenState();
}

class GoogleMapScreenState extends State<GoogleMapScreen> {
  // with AfterLayoutMixin<GoogleMapScreen> {
  
  Completer<GoogleMapController> _controller = Completer();

  ClusteringHelper? clusteringHelper;
  List<LatLngAndGeohash>? list;

  List<Marker> markers = [];
  var mMapType = MapType.normal;


  initMemoryClustering(context) async {
    list = await getListOfLatLngAndGeoHash(context);
    if (list != null) {
      clusteringHelper = ClusteringHelper.forMemory(
        list: list!,
        updateMarkers: updateMarkers,
        aggregationSetup: AggregationSetup(markerSize: 150), bitmapAssetPathForSingleMarker: '', // You can customize marker size, colors and size limits
      );
      setState(() {});
    }
    setState(() {});
  }

  updateMarkers(Set<Marker> markers) {
    this.markers = markers.toList();
  }

  @override
  void initState() {
    super.initState();
    afterBuildCreated(() {
      initMemoryClustering(context);
    });
  }

  // @override
  void afterFirstLayout(BuildContext context) {
    initMemoryClustering(context);
  }

  @override
  Widget build(BuildContext context) {
    changeStatusColor(appColorPrimary);

    CameraPosition initialPosition = CameraPosition(
      target: LatLng(43.7262115, 12.636526499999945),
      zoom: 5,
    );
    CameraPosition newPosition = CameraPosition(bearing: 192.8334901395799, target: LatLng(37.43296265331129, -122.08832357078792), tilt: 59.440717697143555, zoom: 19.151926040649414);
    return Scaffold(
      appBar: appBar(context, 'Google Maps with Clustering', actions: buildActionButtons()),
      body: clusteringHelper != null
          ? GoogleMap(
              compassEnabled: true,
              zoomGesturesEnabled: true,
              rotateGesturesEnabled: true,
              indoorViewEnabled: true,
              trafficEnabled: true,
              mapType: mMapType,
              markers: markers.toSet(),
              onCameraMove: (newPosition) => clusteringHelper?.onCameraMove(newPosition, forceUpdate: false),
              onCameraIdle: clusteringHelper?.onMapIdle,
              initialCameraPosition: initialPosition,
              onTap: _handleTap,
              onMapCreated: (GoogleMapController controller) {
                clusteringHelper?.mapController = controller;
                _controller.complete(controller);
                clusteringHelper?.updateMap();

                setState(() {});
              },
            )
          : SizedBox(),
      floatingActionButton: FloatingActionButton(
        child: Icon(
          Icons.location_on,
          color: white,
        ),
        onPressed: () async {
          final GoogleMapController controller = await _controller.future;
          controller.animateCamera(CameraUpdate.newCameraPosition(newPosition));
        },
      ),
    );
  }

  buildActionButtons() {
    return [
      CustomTheme(
        child: PopupMenuButton(
          color: context.scaffoldBackgroundColor,
          itemBuilder: (_) => [
            PopupMenuItem(
              child: InkWell(
                child: Text(
                  'Hybrid',
                  style: primaryTextStyle(),
                ),
                onTap: () {
                  setState(() {
                    mMapType = MapType.hybrid;
                  });
                },
              ),
            ),
            PopupMenuItem(
              child: InkWell(
                child: Text(
                  'Normal',
                  style: primaryTextStyle(),
                ),
                onTap: () {
                  setState(() {
                    mMapType = MapType.normal;
                  });
                },
              ),
            ),
            PopupMenuItem(
              child: InkWell(
                child: Text(
                  'Satellite',
                  style: primaryTextStyle(),
                ),
                onTap: () {
                  setState(() {
                    mMapType = MapType.satellite;
                  });
                },
              ),
            ),
            PopupMenuItem(
              child: InkWell(
                child: Text(
                  'Terrain',
                  style: primaryTextStyle(),
                ),
                onTap: () {
                  setState(() {
                    mMapType = MapType.terrain;
                  });
                },
              ),
            ),
          ],
        ),
      )
    ];
  }

  Future<String> getLocation(LatLng point) async {
    // var coordinates = Coordinates(point.latitude, point.longitude);
    // var addresses = await Geocoder.local.findAddressesFromCoordinates(coordinates);
    // return addresses.first.addressLine;
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        point.latitude,
        point.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        return "${place.street}, ${place.locality}, ${place.postalCode}, ${place.country}";
      }
      return "Unknown location";
    } catch (e) {
      print("Geocoding error: $e");
      return "Could not fetch location";
    }
  }


  void _handleTap(LatLng point) async {
    toasty(context, 'Fetching Location');
    try {
      var location = await getLocation(point);
      setState(() {
        markers.add(Marker(
          markerId: MarkerId(point.toString()),
          position: point,
          draggable: true,
          infoWindow: InfoWindow(
            title: location,
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        ));
      });
    } catch (e) {
      toasty(context, 'Error fetching location: ${e.toString()}');
    }
  }
}
