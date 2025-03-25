import 'package:flutter/material.dart';
import 'package:push_notification/main/model/AppModel.dart';
import 'package:push_notification/main/screens/ProKitScreenListing.dart';

Map<String, WidgetBuilder> routes() {
  return <String, WidgetBuilder>{
    ProKitScreenListing.tag: (context) => ProKitScreenListing(ProTheme()),
  };
}
