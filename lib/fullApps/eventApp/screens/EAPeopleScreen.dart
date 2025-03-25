import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/fullApps/eventApp/screens/EAExplorerScreen.dart';
import 'package:push_notification/fullApps/eventApp/screens/EASearchPeopleScreen.dart';
import 'package:push_notification/fullApps/eventApp/utils/EAColors.dart';
import 'package:push_notification/fullApps/eventApp/utils/EAapp_widgets.dart';

import 'EAMayBEYouKnowScreen.dart';

class EAPeopleScreen extends StatefulWidget {
  @override
  EAPeopleScreenState createState() => EAPeopleScreenState();
}

class EAPeopleScreenState extends State<EAPeopleScreen> {
  final _kTabs = <Tab>[
    Tab(text: "MAYBE YOU KNOW"),
    Tab(text: 'EXPLORER'),
  ];

  final _kTabPages = <Widget>[
    EAMayBEYouKnowScreen(),
    EAExplorerScreen(),
  ];

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getAppBar(
        "People",
        center: true,
        actions: [
          IconButton(
              onPressed: () {
                EASearchPeopleScreen().launch(context);
              },
              icon: Icon(Icons.search, color: white))
        ],
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          DefaultTabController(
            length: 2,
            child: Column(
              children: <Widget>[
                Container(
                  width: context.width(),
                  child: Material(
                    color: Colors.white,
                    child: TabBar(
                      tabs: _kTabs,
                      indicatorColor: primaryColor1,
                      labelColor: primaryColor1,
                      unselectedLabelColor: grey,
                    ),
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    physics: BouncingScrollPhysics(),
                    children: _kTabPages,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
