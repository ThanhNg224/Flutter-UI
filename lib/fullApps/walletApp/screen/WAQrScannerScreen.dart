import 'dart:io';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:push_notification/fullApps/walletApp/utils/WAColors.dart';

class WAQrScannerScreen extends StatefulWidget {
  static String tag = '/WAQrScannerScreen';

  @override
  WAQrScannerScreenState createState() => WAQrScannerScreenState();
}

class WAQrScannerScreenState extends State<WAQrScannerScreen> {
  // MobileScannerController replaces QRViewController
  final MobileScannerController controller = MobileScannerController();

  String? result; // We'll store the scanned string here

  @override
  void reassemble() {
    super.reassemble();
    // Equivalent to pausing/resuming the camera
    if (Platform.isAndroid) {
      controller.stop();
    }
    controller.start();
  }

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    setStatusBarColor(
      Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    );
  }

  @override
  void dispose() {
    // Restore status bar color
    setStatusBarColor(
      Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    );
    // Dispose the MobileScannerController
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // This replaces your _buildQrView(context)
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              for (final barcode in capture.barcodes) {
                setState(() {
                  result = barcode.rawValue;
                });
                debugPrint('Scanned result: $result');
                // Do something with the scanned data...
              }
            },
          ),
          // -- The rest of your UI overlay remains basically the same --
          Column(
            children: [
              30.height,
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: EdgeInsets.all(8),
                  margin: EdgeInsets.all(8),
                  decoration: boxDecorationWithRoundedCorners(
                    backgroundColor: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Icon(Icons.arrow_back, color: Colors.white),
                ).onTap(() {
                  finish(context);
                }).paddingOnly(top: 8, right: 16),
              ),
              30.height,
              Text('Hold your Card inside the frame',
                  style: boldTextStyle(color: Colors.white, size: 18)),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 60,
              width: 60,
              padding: EdgeInsets.all(8),
              decoration: boxDecorationWithRoundedCorners(
                borderRadius: radius(30),
                backgroundColor: Colors.white,
              ),
              child: Icon(Icons.close, color: WAPrimaryColor),
            ).onTap(() {
              finish(context);
            }),
          ).paddingBottom(60),
        ],
      ),
    );
  }
}
