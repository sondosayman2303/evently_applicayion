import 'package:assignment/core/resources/AppStyle.dart';
import 'package:assignment/core/resources/RoutesManager.dart';
import 'package:assignment/ui/login/screens/login_screen.dart';
import 'package:assignment/ui/onBoarding/screens/onboarding_screen.dart';
import 'package:assignment/ui/splash/screen/splash_screen.dart';
import 'package:assignment/ui/start/screen/start_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'core/cache/prefs_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await PrefsManager.init();
  runApp(EasyLocalization(
      supportedLocales: [
        Locale('en'),
        Locale('ar'),
      ],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      startLocale: Locale("en"),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme:AppStyle.lightTheme,
      darkTheme: AppStyle.darkTheme   ,
      themeMode: ThemeMode.dark,
      initialRoute:RoutesManager.splash ,
      routes: {
        RoutesManager.splash:(_)=>SplashScreen(),
        RoutesManager.start:(_)=>StartScreen(),
        RoutesManager.onboarding:(_)=>onBoardingScreen(),
        RoutesManager.login:(_)=>loginScreen(),
      },
    );
  }
}


