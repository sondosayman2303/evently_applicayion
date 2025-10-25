import 'package:assignment/core/resources/ColorsManager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/resources/AssetsManager.dart';
import '../../../core/resources/RoutesManager.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.lightBackgroundColor,
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 110,right: 110,top: 140),
            child: Image.asset(AssetsManager.logo).animate().scale(duration: Duration(seconds: 4)),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left:15),
        child: Image.asset(AssetsManager.name),
      ),
    );
  }
}