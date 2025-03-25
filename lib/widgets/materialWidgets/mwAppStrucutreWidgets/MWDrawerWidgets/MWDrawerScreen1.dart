// import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/main.dart';
import 'package:push_notification/main/utils/AppColors.dart';
// import 'package:push_notification/main/utils/AppWidget.dart';

class MWDrawerScreen1 extends StatefulWidget {
  static String tag = '/MWDrawerScreen1';

  @override
  _MWDrawerScreen1State createState() => _MWDrawerScreen1State();
}

class _MWDrawerScreen1State extends State<MWDrawerScreen1> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    await Future.delayed(Duration(seconds: 1));
    scaffoldKey.currentState!.openDrawer();
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: scaffoldKey,
        appBar: AppBar(
          iconTheme: IconThemeData(color: appStore.iconColor),
          title: Text('With Multiple Account Selection',
              style: TextStyle(color: appStore.textPrimaryColor, fontSize: 22)),
        ),
        drawer: Drawer(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UserAccountsDrawerHeader(
                currentAccountPicture: Image.asset(
                  // placeholder: placeholderWidgetFn() as Widget Function(
                  //     BuildContext, String)?,
                  // imageUrl:
                      'images/widgets/materialWidgets/mwAppStructureWidgets/Drawer/john_doe.jpg',
                  fit: BoxFit.cover,
                ).cornerRadiusWithClipRRect(100),
                accountName: Text('john Doe'),
                otherAccountsPictures: [
                  Image.asset(
                    // placeholder: placeholderWidgetFn() as Widget Function(
                    //     BuildContext, String)?,
                    // imageUrl:
                        'images/widgets/materialWidgets/mwAppStructureWidgets/Drawer/lynx.png',
                    fit: BoxFit.cover,
                  ).cornerRadiusWithClipRRect(100),
                  Image.asset(
                    // placeholder: placeholderWidgetFn() as Widget Function(
                    //     BuildContext, String)?,
                    // imageUrl:
                        'images/widgets/materialWidgets/mwAppStructureWidgets/Drawer/lara.jpg',
                    fit: BoxFit.cover,
                  ).cornerRadiusWithClipRRect(100),
                ],
                accountEmail: Text('johndoe@gmail.com'),
              ),
              ListTile(
                title: Text(
                  "Home",
                  style: boldTextStyle(),
                ),
                leading: Icon(Icons.home, color: appStore.iconColor),
                onTap: () {
                  scaffoldKey.currentState!.openEndDrawer();
                  toasty(context, 'Home');
                },
              ),
              ListTile(
                title: Text(
                  "Photos",
                  style: boldTextStyle(),
                ),
                leading: Icon(Icons.photo, color: appStore.iconColor),
                onTap: () {
                  scaffoldKey.currentState!.openEndDrawer();
                  toasty(context, 'Photos');
                },
              ),
              ListTile(
                title: Text(
                  "Movies",
                  style: boldTextStyle(),
                ),
                leading: Icon(Icons.movie, color: appStore.iconColor),
                onTap: () {
                  scaffoldKey.currentState!.openEndDrawer();
                  toasty(context, 'Movies');
                },
              ),
              ListTile(
                title: Text(
                  "Notification",
                  style: boldTextStyle(),
                ),
                leading: Icon(Icons.notifications, color: appStore.iconColor),
                onTap: () {
                  scaffoldKey.currentState!.openEndDrawer();
                  toasty(context, 'Notification');
                },
              ),
              ListTile(
                title: Text(
                  "Settings",
                  style: boldTextStyle(),
                ),
                leading: Icon(Icons.settings, color: appStore.iconColor),
                onTap: () {
                  scaffoldKey.currentState!.openEndDrawer();
                  toasty(context, 'Settings');
                },
              ),
              Divider(),
              Text(
                'About Us',
                style: boldTextStyle(),
              ).paddingAll(12.0).onTap(() {
                scaffoldKey.currentState!.openEndDrawer();
                toasty(context, 'About us');
              }),
              Text(
                'Privacy Policy',
                style: boldTextStyle(),
              ).paddingAll(12.0).onTap(() {
                scaffoldKey.currentState!.openEndDrawer();
                toasty(context, 'Privacy Policy');
              }),
            ],
          ),
        ),
        body: MaterialButton(
          onPressed: () {
            scaffoldKey.currentState!.openDrawer();
          },
          child:
              Text('Open Drawer', style: primaryTextStyle(color: whiteColor)),
          padding: EdgeInsets.all(16),
          color: appColorPrimary,
        ).center(),
      ),
    );
  }
}
