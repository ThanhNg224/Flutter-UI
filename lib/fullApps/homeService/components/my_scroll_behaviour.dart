import 'package:flutter/material.dart';

class MyScrollBehavior extends ScrollBehavior {
  Widget buildViewportChrome(
    final BuildContext context, Widget child, AxisDirection axisDirection) {
    return child;
  }
}