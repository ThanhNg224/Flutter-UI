// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/fullApps/carea/commons/colors.dart';
import 'package:push_notification/main.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

BoxDecoration ButtonDecoration = BoxDecoration(
  border: Border.all(color: Colors.grey.withOpacity(0.2)),
  borderRadius: BorderRadius.circular(40),
);

BoxDecoration CircularGreyDecoration = BoxDecoration(
  color: appStore.isDarkModeOn ? cardDarkColor : primaryGreyColor,
  borderRadius: BorderRadius.circular(45),
);
BoxDecoration CircularBlackDecoration = BoxDecoration(
  color: appStore.isDarkModeOn ? cardDarkColor : Colors.black,
  borderRadius: BorderRadius.circular(45),
);

ButtonStyle ElevatedButtonStyle1 = ButtonStyle(
  minimumSize: const WidgetStatePropertyAll(Size(160, 45)),
  maximumSize: const WidgetStatePropertyAll(Size(160, 45)),
  elevation: const WidgetStatePropertyAll(0),
  side: const WidgetStatePropertyAll(BorderSide(color: Colors.black54)),
  backgroundColor: const WidgetStatePropertyAll(Colors.white),
  foregroundColor: const WidgetStatePropertyAll(Colors.black),
  shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(45))),
);

DotDecoration LightActiveDecoration = DotDecoration(
  color: appStore.isDarkModeOn ? white : Colors.black,
  borderRadius: BorderRadius.circular(20),
  width: 20,
);

DotDecoration LightDecoration = DotDecoration(
    color: Colors.grey.shade400, borderRadius: BorderRadius.circular(20));
