import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:push_notification/main/utils/AppColors.dart';
import 'package:push_notification/main/utils/AppWidget.dart';

class LocalNotificationScreen extends StatefulWidget {
  static String tag = '/LocalNotificationScreen';

  @override
  LocalNotificationScreenState createState() => LocalNotificationScreenState();
}

class LocalNotificationScreenState extends State<LocalNotificationScreen> {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  AndroidInitializationSettings? androidInitializationSettings;
  DarwinInitializationSettings? iosInitializationSettings;
  late InitializationSettings initializationSettings;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    androidInitializationSettings = AndroidInitializationSettings('app_icon2');
    iosInitializationSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      // onDidReceiveNotificationResponse: (id, title, body, payload) {},
    );
    initializationSettings = InitializationSettings(
        android: androidInitializationSettings, iOS: iosInitializationSettings);

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {}
    );

    //require iOS permission
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      await flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
            ?.requestPermissions(
              alert: true,
              badge: true,
              sound: true
            );
    }
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context, "Local Notification"),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appColorPrimary,
              ),
              onPressed: () {
                buildSingleNotification();
              },
              child: Text("Simple notification",
                  style: boldTextStyle(color: Colors.white, size: 16)),
            ).paddingAll(16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appColorPrimary,
              ),
              onPressed: () {
                buildMultipleNotification();
              },
              child: Text("Multiple notification",
                  style: boldTextStyle(color: Colors.white, size: 16)),
            ).paddingAll(8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appColorPrimary,
              ),
              onPressed: () {
                buildBigPictureNotification();
              },
              child: Text("Big Picture notification",
                  style: boldTextStyle(color: Colors.white, size: 16)),
            ).paddingAll(16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appColorPrimary,
              ),
              onPressed: () {
                buildInboxStyleNotification();
              },
              child: Text("Inbox notification",
                  style: boldTextStyle(color: Colors.white, size: 16)),
            ).paddingAll(8)
          ],
        ),
      ).center(),
    );
  }

  Future<void> buildSingleNotification() async {
    AndroidNotificationDetails androidNotificationDetails = const AndroidNotificationDetails(
      'Channel ID',
      'Channel title',
      // 'channel body',
      priority: Priority.high,
      importance: Importance.max,
      icon: '@drawable/favicon',
      channelShowBadge: true,
      largeIcon: DrawableResourceAndroidBitmap("@drawable/favicon"),
    );

    const DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails(
      categoryIdentifier: 'plainCategory',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    NotificationDetails notificationDetail = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails
    );
    await flutterLocalNotificationsPlugin.show(
      0, 'New Notification', 'New User send Message', notificationDetail
    );
  }

  Future<void> buildMultipleNotification() async {
    AndroidNotificationDetails androidNotificationDetails = const  AndroidNotificationDetails(
      'Channel ID',
      'Channel title',
      // 'channel body',
      priority: Priority.high,
      importance: Importance.max,
      groupKey: 'commonMessage',
      icon: '@drawable/favicon',
    );

    const DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails(
      threadIdentifier: 'message_thread',
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails
    );

    // flutterLocalNotificationsPlugin.show(
    //     0, 'New Notification', 'User 1 send Message', notificationDetail);

    // Future.delayed(Duration(milliseconds: 1000), () {
    //   flutterLocalNotificationsPlugin.show(
    //       1, 'New Notification', 'User 2 send Message', notificationDetail);
    // });

    // Future.delayed(Duration(milliseconds: 1500), () {
    //   flutterLocalNotificationsPlugin.show(
    //       2, 'New Notification', 'User 3 send Message', notificationDetail);
    // });

    // List<String> lines = ['user1', 'user2', 'user3'];

    // InboxStyleInformation inboxStyleInformation = InboxStyleInformation(lines,
    //     contentTitle: '${lines.length} messages',
    //     summaryText: 'prokit_flutter.com');

    // AndroidNotificationDetails androidPlatformChannelSpecifics =
    //     AndroidNotificationDetails(
    //   'groupChannelId',
    //   'groupChannelName',
    //   channelDescription: 'groupChannelDescription',
    //   styleInformation: inboxStyleInformation,
    //   groupKey: 'commonMessage',
    //   setAsGroupSummary: true,
    // );

    // NotificationDetails platformChannelSpecifics =
    //     NotificationDetails(android: androidPlatformChannelSpecifics);

    // flutterLocalNotificationsPlugin.show(
    //     3, 'Attention', '${lines.length} messages', platformChannelSpecifics);
    await Future.wait([
      flutterLocalNotificationsPlugin.show(
          0, 'New Message', 'Message from User 1', notificationDetails),
      Future.delayed(const Duration(seconds: 1)),
      flutterLocalNotificationsPlugin.show(
          1, 'New Message', 'Message from User 2', notificationDetails),
      Future.delayed(const Duration(seconds: 2)),
      flutterLocalNotificationsPlugin.show(
          2, 'New Message', 'Message from User 3', notificationDetails),
    ]);

    const DarwinNotificationDetails iosSummaryDetails = DarwinNotificationDetails(
      subtitle: '3 new messages',
    );

    const AndroidNotificationDetails androidSummaryDetails =
        AndroidNotificationDetails(
      'group_channel_id',
      'Group Channel',
      setAsGroupSummary: true,
      icon: '@drawable/favicon',
    );

    await flutterLocalNotificationsPlugin.show(
      3,
      'Group Notification',
      null, // Để trống body cho summary
      const NotificationDetails(
        android: androidSummaryDetails,
        iOS: iosSummaryDetails,
      ),
    );
  }

  Future<void> buildBigPictureNotification() async {
    const BigPictureStyleInformation bigPictureStyleInformation =  BigPictureStyleInformation(
      DrawableResourceAndroidBitmap("atin_logo_06"),
      largeIcon: DrawableResourceAndroidBitmap("@drawable/favicon"),
      contentTitle: 'AT Notification',
    );

    // AndroidNotificationDetails bigPictureNoti = AndroidNotificationDetails(
    //   'bigChannelId', 'bigChannelName',
    //   channelDescription: 'bigChannelDescription',
    //   styleInformation: bigPictureStyleInformation
    // );

    const AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      'big_picture_channel',
      'Big Pictures',
      styleInformation: bigPictureStyleInformation,
      icon: '@drawable/favicon',
    );

    const DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails(
      attachments: [DarwinNotificationAttachment('atin_logo_06')],
    );

    // NotificationDetails platformChannelSpecifics = NotificationDetails(
    //   android: bigPictureNoti
    // );

    // await flutterLocalNotificationsPlugin.show(
    //   4, 'New Notification', 'someone send Image', platformChannelSpecifics
    // );
    
    await flutterLocalNotificationsPlugin.show(
      4,
      'Image Notification',
      'Check this out!',
      const NotificationDetails(
        android: androidNotificationDetails,
        iOS: iosNotificationDetails,
      ),
    );
  }

  Future<void> buildInboxStyleNotification() async {
    // InboxStyleInformation inboxInfo = const InboxStyleInformation(
    //   [
    //     "this is a inbox style notification",
    //     "this is use to show an inbox style notification in flutter",
    //     "this is use for more show more text content in flutter"
    //   ],
    //   contentTitle: "Prokit Flutter",
    // );

    const InboxStyleInformation inboxStyleInformation = InboxStyleInformation(
      [
        'First message',
        'Second message',
        'Third message'
      ],
      contentTitle: '3 Messages',
      summaryText: 'AT Innovation',
    );

    // AndroidNotificationDetails infoNotification = AndroidNotificationDetails(
    //     'InboxChannelId', 'InboxChannelName',
    //     channelDescription: 'InboxChannelDescription',
    //     styleInformation: inboxInfo);

    // NotificationDetails infoDetails =
    //     NotificationDetails(android: infoNotification);

    // flutterLocalNotificationsPlugin.show(
    //     5, 'New notification', 'Inbox Notification Flutter', infoDetails);
    
    const AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      'inbox_channel',
      'Inbox Style',
      styleInformation: inboxStyleInformation,
      icon: '@drawable/favicon',
    );

    // Cấu hình iOS
    const DarwinNotificationDetails iosNotificationDetails = DarwinNotificationDetails(
      subtitle: '3 new messages in inbox',
    );

    await flutterLocalNotificationsPlugin.show(
      5,
      'Inbox Notification',
      null,
      const NotificationDetails(
        android: androidNotificationDetails,
        iOS: iosNotificationDetails
      ),
    );
  }
}
