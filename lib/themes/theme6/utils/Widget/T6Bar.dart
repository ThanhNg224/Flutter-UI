import 'package:flutter/cupertino.dart';
// import 'package:push_notification/defaultTheme/screen/DTPaymentProcessScreen.dart';
import 'package:simple_animations/simple_animations.dart';

import '../T6Colors.dart';

class Bar extends StatelessWidget {
  final double height;

  final int _baseDurationMs = 1000;
  final double _maxElementHeight = 100;

  const Bar(this.height, {super.key});

  @override
  Widget build(BuildContext context) {
    return PlayAnimationBuilder<double>(
      duration: Duration(milliseconds: (height * _baseDurationMs).round()),
      tween: Tween(begin: 0.0, end: height),
      builder: (context, animatedHeight, child) {
        return Column(
          children: <Widget>[
            Container(
              height: (1 - animatedHeight) * _maxElementHeight,
            ),
            Container(
              width: 6,
              height: animatedHeight * _maxElementHeight,
              color: t6colorPrimary,
            ),
          ],
        );
      },
    );
  }
}
