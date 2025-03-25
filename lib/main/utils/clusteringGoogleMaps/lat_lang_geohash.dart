
import 'dart:math';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:dart_geohash/dart_geohash.dart';

class LatLngAndGeohash {
  // TODO Without NullSafety Geo hash
  final LatLng location;
  late String geohash;
  static final GeoHasher _geoHasher = GeoHasher();
  
  LatLngAndGeohash(this.location) {
    geohash = _geoHasher.encode(location.latitude, location.longitude);
  }

  LatLngAndGeohash.fromMap(Map<String, dynamic> map) : location = LatLng(map['lat'], map['long']) {
    geohash = _geoHasher.encode(location.latitude, location.longitude);
  }

  getId() {
    return "${location.latitude}_${location.longitude}_${Random().nextInt(10000)}";
  }
}
