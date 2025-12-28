
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:najwa_brighach/core/config/constants/auth_constants.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/services/debug_ervices/debug_service.dart';
import 'package:najwa_brighach/core/services/storage_services/storage_service.dart';

import 'core/const/token_key.dart';
import 'core/helper/shared_preferences_helper.dart';
import 'core/route/route.dart';
import 'feature/notification_channel/android_notification_channel.dart';
import 'firebase_options.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await SharedPreferencesHelper().init();
  await NotificationService().init();

  String? loginCheck = SharedPreferencesHelper().getString(TokenKey.login);

  String initialRoute;
  if (loginCheck != null) {
    initialRoute = AppRoutes.onboardingLearnFirst;
  } else {
    initialRoute = AppRoutes.splashScreen;
  }

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    DebugServices().logInfo(
      "Token: ${StorageService().getData(AuthConstants.accessToken)}",
    );
    return GetMaterialApp(
      title: 'Najwa Brighach',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.dmSansTextTheme(),
        scaffoldBackgroundColor: AppColors.scaffoldBgColor,
      ),
      initialRoute: initialRoute,
      getPages: AppRoutes.routes,
      // home: NotGetCertificateScreen(),
      builder: EasyLoading.init(),
    );
  }
}





// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
// }
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   await GetStorage.init();
//
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//
//   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//
//   await SharedPreferencesHelper().init();
//   await NotificationService().init();
//
//   String? loginCheck = SharedPreferencesHelper().getString(TokenKey.login);
//
//   String initialRoute;
//   if (loginCheck != null) {
//     initialRoute = AppRoutes.onboardingLearnFirst;
//   } else {
//     initialRoute = AppRoutes.splashScreen;
//   }
//
//   runApp(AppLifecycleLogger(child: MyApp(initialRoute: initialRoute)));
// }
//
// class MyApp extends StatelessWidget {
//   final String initialRoute;
//
//   const MyApp({super.key, required this.initialRoute});
//
//   @override
//   Widget build(BuildContext context) {
//     AppSizes().init(context);
//     DebugServices().logInfo(
//       "Token: ${StorageService().getData(AuthConstants.accessToken)}",
//     );
//     return GetMaterialApp(
//       title: 'Najwa Brighach',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         textTheme: GoogleFonts.dmSansTextTheme(),
//         scaffoldBackgroundColor: AppColors.scaffoldBgColor,
//       ),
//       initialRoute: initialRoute,
//       getPages: AppRoutes.routes,
//       // home: NotGetCertificateScreen(),
//       builder: EasyLoading.init(),
//     );
//   }
// }
//
// // Wrap your existing app without modifying it
// class AppLifecycleLogger extends StatefulWidget {
//   final Widget child;
//
//   const AppLifecycleLogger({super.key, required this.child});
//
//   @override
//   State<AppLifecycleLogger> createState() => _AppLifecycleLoggerState();
// }
//
// class _AppLifecycleLoggerState extends State<AppLifecycleLogger>
//     with WidgetsBindingObserver {
//   late SignInController signInController;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     signInController = Get.put(SignInController());
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     super.dispose();
//   }
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     // Call API when app goes to background
//     if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
//       log("App is going to background, calling API...");
//       signInController.setEnd(); // your API call
//       log("API triggered");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return widget.child;
//   }
// }
//
