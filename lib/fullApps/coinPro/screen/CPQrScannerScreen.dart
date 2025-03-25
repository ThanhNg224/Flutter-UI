import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:push_notification/fullApps/coinPro/utils/CPColors.dart';

class CPQrScannerScreen extends StatefulWidget {
  @override
  CPQrScannerScreenState createState() => CPQrScannerScreenState();
}

class CPQrScannerScreenState extends State<CPQrScannerScreen> {
  // Instead of QRViewController, use MobileScannerController.
  final MobileScannerController controller = MobileScannerController();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    // Any setup you need
  }

  @override
  void dispose() {
    // Dispose the MobileScannerController
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // This replaces QRView from qr_code_scanner
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              // capture.barcodes is a list of scanned barcodes
              // capture.image is the raw camera image (if you need it)
              for (final barcode in capture.barcodes) {
                debugPrint('Scanned code: ${barcode.rawValue}');
                // Do something with the data...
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
                  ),
                  child: Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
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
                backgroundColor: context.cardColor,
              ),
              child: Icon(Icons.close, color: CPPrimaryColor),
            ).onTap(
              () {
                finish(context);
              },
            ),
          ).paddingBottom(60),
        ],
      ),
    );
  }
}
