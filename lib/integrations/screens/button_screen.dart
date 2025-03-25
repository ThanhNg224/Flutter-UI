import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_reaction_button/flutter_reaction_button.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/main.dart';
import 'package:push_notification/main/utils/AppColors.dart';
import 'package:push_notification/main/utils/AppWidget.dart';
import 'package:push_notification/main/utils/fab_circular_menu.dart';

class ButtonScreen extends StatefulWidget {
  static String tag = '/ButtonScreen';

  @override
  ButtonScreenState createState() => ButtonScreenState();
}

class ButtonScreenState extends State<ButtonScreen> {
  //   The menu can be handled using a key
  final GlobalKey<FabCircularMenuState> fabKey = GlobalKey();

  //  maintain the state of the response on loader of button.
  int _state = 0;
  String changeText = 'Login';

  //   List of the Reaction on the click of button
  List<Reaction> reaction = [
    Reaction(
      // id: 1,
      value: "Like",
      previewIcon: _buildPreviewIcon('images/Reaction/images/like.gif'),
      icon: _buildIcon(
        'images/Reaction/images/like_fill.png',
        'Like',
        Color(0XFF3b5998),
      ),
    ),
    Reaction(
      // id: 2,
      value: "Love",
      previewIcon: _buildPreviewIcon('images/Reaction/images/love.gif'),
      icon: _buildIcon(
        'images/Reaction/images/love.png',
        'Love',
        Color(0XFFed5168),
      ),
    ),
    Reaction(
      // id: 3,
      value: "Wow",
      previewIcon: _buildPreviewIcon('images/Reaction/images/wow.gif'),
      icon: _buildIcon(
        'images/Reaction/images/wow.png',
        'Wow',
        Color(0XFFffda6b),
      ),
    ),
    Reaction(
      // id: 4,
      value: "Haha",
      previewIcon: _buildPreviewIcon('images/Reaction/images/haha.gif'),
      icon: _buildIcon(
        'images/Reaction/images/haha.png',
        'Haha',
        Color(0XFFffda6b),
      ),
    ),
    Reaction(
      // id: 5,
      value: "Sad",
      previewIcon: _buildPreviewIcon('images/Reaction/images/sad.gif'),
      icon: _buildIcon(
        'images/Reaction/images/sad.png',
        'Sad',
        Color(0XFFffda6b),
      ),
    ),
    Reaction(
      // id: 6,
      value: "Angry",
      previewIcon: _buildPreviewIcon('images/Reaction/images/angry.gif'),
      icon: _buildIcon(
        'images/Reaction/images/angry.png',
        'Angry',
        Color(0XFFf05766),
      ),
    ),
  ];

  //   List of the Reaction on the click of button
  List<Reaction> reaction2 = [
    Reaction(
      // id: 1,
      value: "Whatsapp",
      previewIcon:
          _buildPreviewIcon('images/Reaction/images/SocialMedia/whatsapp.png'),
      icon: _buildIcon(
        'images/Reaction/images/SocialMedia/media.png',
        'Contact us',
        Colors.grey[600],
      ),
    ),
    Reaction(
      // id: 2,
      value: "Facebook",
      previewIcon:
          _buildPreviewIcon('images/Reaction/images/SocialMedia/fb1.png'),
      icon: _buildIcon(
        'images/Reaction/images/SocialMedia/media.png',
        'Contact us',
        Colors.grey[600],
      ),
    ),
    Reaction(
      // id: 3,
      value: "Wordpress",
      previewIcon:
          _buildPreviewIcon('images/Reaction/images/SocialMedia/wordpress.png'),
      icon: _buildIcon(
        'images/Reaction/images/SocialMedia/media.png',
        'Contact us',
        Colors.grey[600],
      ),
    ),
    Reaction(
      // id: 4,
      value: "Map",
      previewIcon:
          _buildPreviewIcon('images/Reaction/images/SocialMedia/map.png'),
      icon: _buildIcon(
        'images/Reaction/images/SocialMedia/media.png',
        'Contact us',
        Colors.grey[600],
      ),
    ),
    Reaction(
      // id: 5,
      value: "Linkedin",
      previewIcon:
          _buildPreviewIcon('images/Reaction/images/SocialMedia/linkedin.png'),
      icon: _buildIcon(
        'images/Reaction/images/SocialMedia/media.png',
        'Contact us',
        Colors.grey[600],
      ),
    ),
    Reaction(
      // id: 6,
      value: "Youtube",
      previewIcon:
          _buildPreviewIcon('images/Reaction/images/SocialMedia/youtube.png'),
      icon: _buildIcon(
        'images/Reaction/images/SocialMedia/media.png',
        'Contact us',
        Colors.grey[600],
      ),
    ),
  ];

  void animateButton() {
    setState(() {
      _state = 1;
    });
    Timer(Duration(milliseconds: 3300), () {
      setState(() {
        _state = 0;
        changeText = 'Login Successfull';
        Timer(Duration(milliseconds: 3300), () {
          setState(() {
            changeText = 'Login';
          });
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    changeStatusColor(appColorPrimary);

    return Scaffold(
      appBar: appBar(context, 'Button'),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: <Widget>[
          SizedBox(height: 10),
          Text(
            'Reaction Buttons',
            style: boldTextStyle(),
          ),
          // 20.height,
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              ReactionButton(
                onReactionChanged: (reaction) {
                  // ignore: deprecated_member_use
                  print('reaction selected value: ${reaction?.value}');
                },
                //  Apply the list
                reactions: reaction,
                // Specify the Elevation.
                boxColor: Colors.white,
                boxElevation: 10,
                boxRadius: 10,
                itemSize: Size(40, 40),
                isChecked: false,
                // Initial reaction when the screen loads
                selectedReaction: Reaction<String>(
                  value: "Like",
                  previewIcon:
                      _buildPreviewIcon('images/Reaction/images/like.png'),
                  icon: _buildIcon('images/Reaction/images/like.png', 'Like',
                      Colors.grey[600]),
                ),
              ),
              ReactionButton(
                onReactionChanged: (reaction) {
                  //  Handle the respose of the reaction the user select.
                  Object message = reaction?.value ?? '';
                  print('reaction selected value: $message');
                  toasty(context, 'You clicked $message share');
                },
                reactions: reaction2,
                boxColor: Colors.white,
                boxElevation: 10,
                boxRadius: 10,
                itemSize: Size(40, 40),
                isChecked: false,
                selectedReaction: Reaction(
                  value: "Contact us",
                  icon: _buildIcon(
                      'images/Reaction/images/SocialMedia/media.png',
                      'Contact us',
                      appStore.isDarkModeOn
                          ? Colors.transparent
                          : Colors.grey[600]),
                ),
              ),
            ],
          ),
          10.height,
          Divider(),
          10.height,
          Text(
            'Button with Progress Bar',
            style: boldTextStyle(),
          ),
          SizedBox(height: 10),
          Container(
            margin: EdgeInsets.all(10),
            height: 50.0,
            width: MediaQuery.of(context).size.width,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0)),
                backgroundColor: Color(0xFF8998FF),
                padding: EdgeInsets.all(0.0),
              ),
              child: _state != 1
                  ? Text(
                      changeText,
                      style: TextStyle(color: Colors.white, fontSize: 16.0),
                    )
                  : SizedBox(
                      height: 36.0,
                      width: 36.0,
                      child: CircularProgressIndicator(
                        value: null,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
              onPressed: () {},
              /* onHighlightChanged: (isPressed) {
                setState(() {
                  if (_state == 0) {
                    animateButton();
                  }
                });
              },*/
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildPreviewIcon(String path) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3.5, vertical: 5),
      child: Image.asset(path, height: 40),
    );

Widget _buildIcon([String? path, String? text, Color? textColor]) => Container(
      color: Colors.transparent,
      child: Row(
        children: <Widget>[
          Image.asset(
            path!,
            height: 24,
          ),
          10.width,
          Text(
            text!,
            style: boldTextStyle(
              size: 16,
            ),
          ),
        ],
      ),
    );
