import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/main.dart';
import 'package:push_notification/main/screens/ProKitLauncher.dart';
import 'package:push_notification/main/utils/AppColors.dart';
import 'package:push_notification/main/utils/AppConstant.dart';

class AppSplashScreen extends StatefulWidget {
  static String tag = '/';
  final String routeName;

  AppSplashScreen({this.routeName = "/"});

  @override
  _AppSplashScreenState createState() => _AppSplashScreenState();
}

class _AppSplashScreenState extends State<AppSplashScreen> with SingleTickerProviderStateMixin {
  AnimationController? scaleController;
  Animation<double>? scaleAnimation;

  bool _a = false;
  bool _c = false;
  bool _d = false;
  bool _e = false;
  bool secondAnim = false;

  Color boxColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    Timer(Duration(milliseconds: 600), () {
      setState(() {
        boxColor = context.iconColor;
        _a = true;
      });
    });
    Timer(Duration(milliseconds: 1500), () {
      setState(() {
        boxColor = context.scaffoldBackgroundColor;
        _c = true;
      });
    });
    Timer(Duration(milliseconds: 1700), () {
      setState(() {
        _e = true;
      });
    });
    Timer(Duration(milliseconds: 3200), () {
      secondAnim = true;

      scaleController = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 1000),
      )..forward();
      scaleAnimation = Tween<double>(begin: 0.0, end: 12).animate(scaleController!);

      setState(() {
        boxColor = context.scaffoldBackgroundColor;
        _d = true;
      });
    });

    Timer(Duration(milliseconds: 4200), () {
      secondAnim = true;
      setState(() {});
      if (isWeb || isLinux) {
        if (widget.routeName == "/") {
          ProKitLauncher().launch(context, isNewTask: true);
        } else {
          Navigator.of(context).pushNamed(widget.routeName);
        }
      } else {
        ProKitLauncher().launch(context, isNewTask: true);
      }
    });
    afterBuildCreated(() async {
      setValue(appOpenCount, (getIntAsync(appOpenCount)) + 1);
      await appStore.setLanguage(getStringAsync(SELECTED_LANGUAGE_CODE, defaultValue: defaultLanguage), context: context);
    });
  }

  @override
  void dispose() {
    scaleController!.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    double _h = context.height();
    double _w = context.width();

    return Scaffold(
      backgroundColor: context.scaffoldBackgroundColor,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: _d ? 900 : 2500),
              curve: _d ? Curves.fastLinearToSlowEaseIn : Curves.elasticOut,
              height: _d
                  ? 0
                  : _a
                      ? _h / (kIsWeb ? 2.5 : 4.5)
                      : 20,
              width: 20,
            ),
            AnimatedContainer(
              duration: Duration(seconds: _c ? 2 : 0),
              curve: Curves.fastLinearToSlowEaseIn,
              height: _d
                  ? _h
                  : _c
                      ? 130
                      : 50,
              width: _d
                  ? _w
                  : _c
                      ? 130
                      : 50,
              decoration: BoxDecoration(
                  color: boxColor,
                  //shape: _c? BoxShape.rectangle : BoxShape.circle,
                  borderRadius: _d ? BorderRadius.only() : BorderRadius.circular(30)),
              child: secondAnim
                  ? Center(
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(color: appStore.isDarkModeOn ? context.cardColor : appSplashSecondaryColor, shape: BoxShape.circle),
                        child: AnimatedBuilder(
                          animation: scaleAnimation!,
                          builder: (c, child) => Transform.scale(
                            scale: scaleAnimation!.value,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: appStore.isDarkModeOn ? context.cardColor : appSplashSecondaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: _e ? Image.asset('images/app/atin_logo_06.png', height: 750, width: 950, fit: BoxFit.contain) : SizedBox(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
