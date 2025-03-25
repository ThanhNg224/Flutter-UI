import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
// import 'package:flutter_mobx/flutter_mobx.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:nb_utils/nb_utils.dart';
// import 'package:push_notification/defaultTheme/screen/DTWalkThoughScreen.dart';
import 'package:push_notification/main.dart';
// import 'package:push_notification/main/model/AppModel.dart';
import 'package:push_notification/main/utils/AppColors.dart';
import 'package:push_notification/main/utils/AppConstant.dart';
// import 'package:push_notification/main/utils/AppDataProvider.dart';
// import 'package:push_notification/main/utils/AppImages.dart';
// import 'package:push_notification/main/utils/AppStrings.dart';
// import 'package:push_notification/main/utils/AppWidget.dart';
import 'package:url_launcher/url_launcher.dart';

class DownloadSourceCodeDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: context.scaffoldBackgroundColor,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(16),
        ),
        width: MediaQuery.of(context).size.width,
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              GestureDetector(
                onTap: () {
                  finish(context);
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                      padding: EdgeInsets.only(top: 8, right: 16),
                      child: Icon(Icons.close, color: appStore.iconColor)),
                ),
              ),
              Image.asset('images/app/atin_logo_06.png', height: 100),
              SizedBox(height: 18),
              Text("Download the source code", style: boldTextStyle(size: 20))
                  .fit(),
              SizedBox(height: 8),
              Text(
                  "Click here to check the newest version app.",
                  style: secondaryTextStyle(size: 16),
                  textAlign: TextAlign.center),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColorPrimary,
                ),
                onPressed: () {
                  finish(context);
                  launchUrl(SourceCodeUrl as Uri);
                },
                child: Text('Download', style: primaryTextStyle(color: white)),
              ).paddingOnly(bottom: 24)
            ],
          ),
        ),
      ),
    );
  }
}
