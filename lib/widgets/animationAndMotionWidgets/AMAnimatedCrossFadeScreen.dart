import 'package:flutter/material.dart';
import 'package:push_notification/main/utils/AppWidget.dart';
import 'package:nb_utils/nb_utils.dart';

// import '../../main.dart';

class AMAnimatedCrossFadeScreen extends StatefulWidget {
  static String tag = '/AMAnimatedCrossFadeScreen';

  @override
  AMAnimatedCrossFadeScreenState createState() =>
      AMAnimatedCrossFadeScreenState();
}

class AMAnimatedCrossFadeScreenState extends State<AMAnimatedCrossFadeScreen> {
  CrossFadeState _crossFadeState = CrossFadeState.showFirst;

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _crossFadeState = CrossFadeState.showFirst;
        });
      }
    });

    Future.delayed(const Duration(seconds: 3), () async {
      if (mounted) {
        setState(() {
          _crossFadeState = CrossFadeState.showSecond;
        });
      }

      await Future.delayed(Duration(seconds: 3));
      if (mounted) {
        init();
      }
    });
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: context.scaffoldBackgroundColor,
          appBar: appBar(context, 'Animated Cross Fade'),
          body: Center(
            child: AnimatedCrossFade(
              duration: Duration(seconds: 3),
              firstChild:
                  FlutterLogo(style: FlutterLogoStyle.horizontal, size: 150.0),
              secondChild: FlutterLogo(size: 150.0),
              crossFadeState: _crossFadeState,
            ),
          )),
    );
  }
}
