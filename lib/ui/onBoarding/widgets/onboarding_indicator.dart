import 'package:assignment/core/cache/prefs_manager.dart';
import 'package:assignment/core/resources/RoutesManager.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/models/onboarding_models/onboarding_model.dart';
import '../../../core/resources/AssetsManager.dart';
import '../../../core/resources/ColorsManager.dart';

class OnboardingIndicator extends StatefulWidget {
  final int currentPageIndex;
  final PageController pageController;
  const OnboardingIndicator({
    super.key,
    required this.currentPageIndex,
    required this.pageController});

  @override
  State<OnboardingIndicator> createState() => _OnboardingIndicatorState();
}

class _OnboardingIndicatorState extends State<OnboardingIndicator> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        widget.currentPageIndex==0
            ? const SizedBox(width: 64,)
            :IconButton(
          onPressed: () {
            widget.pageController.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut);
          },
          icon: Image.asset(AssetsManager.backIcon),),
        DotsIndicator(
          dotsCount:  OnboardingModel.onboardingPages.length,
          animate: true,
          position: widget.currentPageIndex.toDouble(),
          decorator: DotsDecorator(
            activeColor: ColorsManager.primaryColor,
            color: ColorsManager.blackColor,
            size: const Size.square(9.0),
            activeSize: const Size(18.0, 9.0),
            activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
          ),
        ),
        IconButton(
          onPressed: () async {
            if(widget.currentPageIndex<2) {
              widget.pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut);
            }else{
              await PrefsManager.setOnboardingSeen();
              Navigator.pushReplacementNamed(context, RoutesManager.login);
            }
          },
          icon: Image.asset(AssetsManager.nextIcon),),

      ],);
  }
}
