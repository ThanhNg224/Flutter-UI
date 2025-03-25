import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/fullApps/mealime/components/MIAFavMealComponent.dart';
import 'package:push_notification/fullApps/mealime/models/MIAMealModel.dart';
import 'package:push_notification/fullApps/mealime/screens/MIASingleMealScreen.dart';
import 'package:push_notification/fullApps/mealime/utils/MIACommomWidgets.dart';
import 'package:push_notification/fullApps/mealime/utils/MIADataGenerator.dart';

class MIAFavFragment extends StatelessWidget {
  final List<MIAMealModel> favList = getMealList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: miaFragmentAppBar(context, 'Favourites', false),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 16,
              children: favList.map((e) {
                return MIAFavMealComponent(element: e).onTap(() {
                  MIASingleMealScreen(element: e).launch(context);
                });
              }).toList(),
            ).paddingSymmetric(horizontal: 8).center(),
            40.height,
          ],
        ),
      ),
    );
  }
}
