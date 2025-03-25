import 'package:flutter/material.dart';
import 'package:push_notification/fullApps/walletApp/model/WalletAppModel.dart';
import 'package:push_notification/fullApps/walletApp/utils/WADataGenerator.dart';
import 'package:nb_utils/nb_utils.dart';

class WASelectBankComponent extends StatefulWidget {
  static String tag = '/WASelectBankComponent';

  @override
  WASelectBankComponentState createState() => WASelectBankComponentState();
}

class WASelectBankComponentState extends State<WASelectBankComponent> {
  List<WABillPayModel> selectBankList = waSelectBillList();

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    //
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Wrap(
        direction: Axis.horizontal,
        spacing: 16,
        children: selectBankList.map((cardItem) {
          int index = selectBankList.indexOf(cardItem);
          WABillPayModel mData = selectBankList[index];
          return Container(
            height: 100,
            width: 140,
            padding: EdgeInsets.all(16),
            decoration: boxDecorationRoundedWithShadow(12),
            child: Column(
              children: [
                Image.asset(mData.image!,
                    height: 40, width: 40, fit: BoxFit.fill),
                8.height,
                Text(mData.title!, style: boldTextStyle(size: 12)),
              ],
            ),
          );
        }).toList(),
      ).paddingAll(16),
    );
  }
}
