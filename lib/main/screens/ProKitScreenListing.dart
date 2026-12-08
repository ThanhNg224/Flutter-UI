// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/main/model/AppModel.dart';
import 'package:push_notification/main/utils/AppColors.dart';
import 'package:push_notification/main/utils/AppImages.dart';
import 'package:push_notification/main/utils/AppWidget.dart';

import '../../main.dart';
import 'ThemeList.dart';

class ProKitScreenListing extends StatefulWidget {
  static String tag = "/ProKitScreenListing";
  final ProTheme? proTheme;

  ProKitScreenListing(this.proTheme);

  @override
  ProKitScreenListingState createState() => ProKitScreenListingState();
}

class ProKitScreenListingState extends State<ProKitScreenListing> {
  var selectedTab = 0;
  List<ProTheme> list = [];
  List<Color> colors = [appCat1, appCat2, appCat3];

  // BannerAd? myBanner;

  @override
  void initState() {
    super.initState();
    list.addAll(widget.proTheme?.sub_kits ?? const <ProTheme>[]);

    // if (isMobile) {
    //   myBanner = BannerAd(
    //     adUnitId: getBannerAdUnitId()!,
    //     size: AdSize.banner,
    //     request: AdRequest(),
    //     listener: BannerAdListener(
    //       onAdLoaded: (ad) {
    //         setState(() {});
    //       },
    //       onAdFailedToLoad: (ad, error) {
    //         ad.dispose();
    //         print('BannerAd failed to load: $error');
    //       },
    //     ),
    //   );

    //   myBanner!.load();
    // }
    afterBuildCreated(() {
      final background = appStore.scaffoldBackground;
      if (mounted && background != null) changeStatusColor(background);
    });
    //
  }

  @override
  void dispose() {
    // myBanner?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Scaffold(
        appBar: appBar(
          context,
          widget.proTheme?.name ?? 'UI Gallery',
          iconColor: Theme.of(context).iconTheme.color,
          actions: [
            Tooltip(
              message: 'Dark Mode',
              child: Switch(
                value: appStore.isDarkModeOn,
                activeColor: appColorPrimary,
                onChanged: (s) {
                  appStore.toggleDarkMode(value: s);
                  setState(() {});//setState(() {});
                },
              ),
            ),
          ],
        ),
        body: Stack(
          alignment: Alignment.center,
          fit: StackFit.expand,
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 80),
              child: Column(
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.all(16),
                    child: widget.proTheme?.show_cover == true
                        ? Image.asset(app_bg_cover_image,
                            height: context.height() / 4)
                        : null,
                  ),
                  if (list.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No examples in this collection.'),
                    )
                  else
                    ThemeList(list),
                ],
              ),
            ),
            // if (myBanner != null)
            //   Positioned(
            //     child: Container(
            //       child: AdWidget(ad: myBanner!),
            //       color: Colors.white,
            //       width: context.width(),
            //       height: myBanner!.size.height.toDouble(),
            //     ),
            //     bottom: 0,
            //   )
          ],
        ),
      ),
    );
  }
}
