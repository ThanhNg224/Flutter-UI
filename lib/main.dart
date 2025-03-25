//region imports
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:push_notification/api/firebase_api.dart';
import 'package:push_notification/pages/auth_page.dart';
import 'package:push_notification/pages/noti_page.dart';
import 'firebase_options.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:push_notification/fullApps/cloudStorage/model/CSDataModel.dart';
import 'package:push_notification/locale/AppLocalizations.dart';
import 'package:push_notification/main/screens/AppSplashScreen.dart';
import 'package:push_notification/main/store/AppStore.dart';
import 'package:push_notification/main/utils/AppTheme.dart';
import 'package:push_notification/main/utils/flutter_web_frame/flutter_web_frame.dart';
import 'package:push_notification/routes.dart';

import 'locale/Languages.dart';
import 'main/utils/AppConstant.dart';
import 'main/utils/AppDataProvider.dart';
import 'main/utils/app_scroll_behaviour.dart';
//endregion

final navigatorKey = GlobalKey<NavigatorState>();
/// This variable is used to get dynamic colors when theme mode is changed
AppStore appStore = AppStore();

List<CSDataModel> getCloudboxList = getCloudboxData();
List<CSDrawerModel> getCSDrawerList = getCSDrawer();
int currentIndex = 0;
BaseLanguage? language;

late String darkMapStyle;
late String lightMapStyle;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseApi().initNotifications();

  await initialize(aLocaleLanguageList: languageList());

  appStore.toggleDarkMode(value: getBoolAsync(isDarkModeOnPref));
  await appStore.setLanguage(getStringAsync(SELECTED_LANGUAGE_CODE, defaultValue: defaultLanguage));

  darkMapStyle = await rootBundle.loadString('assets/mapStyles/dark.json');
  lightMapStyle = await rootBundle.loadString('assets/mapStyles/light.json');

  defaultRadius = 10;
  defaultToastGravityGlobal = ToastGravity.BOTTOM;

  if (isMobile || isWeb) {
    Firebase.initializeApp().then((value) {
      // MobileAds.instance.initialize();

      // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
    });

    if (isMobile) {
      try {
        OneSignal.initialize(OneSignalId);
      } catch (e) {
        print('${e.toString()}');
      }

      OneSignal.Notifications.addForegroundWillDisplayListener((event) {
        //OSNotificationReceivedEvent? event
        event.preventDefault();

        // return event?.complete(event.notification);
        event.notification.display();
      });

      // OneSignal.shared.disablePush(false);
      // OneSignal.shared.consentGranted(true);
      // OneSignal.shared.requiresUserPrivacyConsent();
      OneSignal.User.pushSubscription.optOut();
      OneSignal.consentGiven(true);
      OneSignal.consentRequired(true);
    }
  }
  runApp(MyApp());
}

class MyAppDemo extends StatelessWidget {
  const MyAppDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent.shade400),
        useMaterial3: false,
      ),
      navigatorKey: navigatorKey,
      home: const AuthPage(),
      routes: {
        NotiPage.route: (context) => const NotiPage()
      },
    );
  }
}

class MyAppVer1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: '$mainAppName${!isMobile ? ' ${platformName()}' : ''}',
        home: AppSplashScreen(),
        theme: !appStore.isDarkModeOn ? AppThemeData.lightTheme : AppThemeData.darkTheme,
        routes: routes(),
        navigatorKey: navigatorKey,
        scrollBehavior: SBehavior(),
        supportedLocales: LanguageDataModel.languageLocales(),
        localizationsDelegates: [AppLocalizations(), GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate],
        localeResolutionCallback: (locale, supportedLocales) => locale,
        locale: Locale(appStore.selectedLanguageCode),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FlutterWebFrame(
      maximumSize: Size(475.0, 812.0),
      enabled: kIsWeb,
      builder: (context) {
        return Observer(
          builder: (_) => MaterialApp(
            debugShowCheckedModeBanner: false,
            title: '$mainAppName${!isMobile ? ' ${platformName()}' : ''}',
            // home: AppSplashScreen(),
            theme: !appStore.isDarkModeOn ? AppThemeData.lightTheme : AppThemeData.darkTheme,
            initialRoute: AppSplashScreen.tag,
            routes: routes(),
            onGenerateInitialRoutes: (route) => [
              MaterialPageRoute(builder: (_) => AppSplashScreen(routeName: route.validate())),
            ],
            navigatorKey: navigatorKey,
            scrollBehavior: AppScrollBehavior(),
            supportedLocales: LanguageDataModel.languageLocales(),
            localizationsDelegates: [
              AppLocalizations(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            localeResolutionCallback: (locale, supportedLocales) => locale,
            locale: Locale(appStore.selectedLanguageCode),
          ),
        );
      },
    );
  }
}


