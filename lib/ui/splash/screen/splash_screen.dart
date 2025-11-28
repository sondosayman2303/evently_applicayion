import 'dart:developer';

import 'package:assignment/core/cache/prefs_manager.dart';
import 'package:assignment/core/resources/ColorsManager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/resources/AssetsManager.dart';
import '../../../core/resources/RoutesManager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late bool isOnBoarding;

  @override
  void initState() {
    isOnBoarding = PrefsManager.getOnboardingSeen();
    log('onboarding: $isOnBoarding');
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 110,right: 110,top: 200),
              child:Image.asset(AssetsManager.logo)
                  .animate(
                onComplete: (controller) async {
                  await Future.delayed(Duration(milliseconds: 500));
                  if (context.mounted) {
                    if(isOnBoarding){
                      Navigator.pushReplacementNamed(context, RoutesManager.login);
                    }else{
                      Navigator.pushReplacementNamed(context, RoutesManager.start);
                    }
                  }
                },
              )
                  .scale(duration: Duration(seconds: 4)),

            ),
          ],
        ),
      bottomNavigationBar:  Padding(
        padding: const EdgeInsets.only(right: 20,left: 20),
        child: Image.asset(AssetsManager.name).animate().flipH(duration:Duration(seconds: 2)),
      ),
        );
  }
}