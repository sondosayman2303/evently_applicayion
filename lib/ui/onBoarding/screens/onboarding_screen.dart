import 'package:assignment/core/models/onboarding_models/onboarding_model.dart';
import 'package:assignment/core/resources/AssetsManager.dart';
import 'package:assignment/ui/onBoarding/widgets/onboarding_indicator.dart';
import 'package:assignment/ui/onBoarding/widgets/onboarding_item.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/ColorsManager.dart';

class onBoardingScreen extends StatefulWidget {

  @override
  State<onBoardingScreen> createState() => _onBoardingScreenState();

}

class _onBoardingScreenState extends State<onBoardingScreen> {
  int currentPageIndex=0;
  final PageController pageController= PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Image.asset(AssetsManager.logoBar,
            height: 50,
            fit:BoxFit.fitHeight ),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
                controller: pageController,
                itemCount: OnboardingModel.onboardingPages.length,
                onPageChanged: (index){
                  currentPageIndex=index;
                  setState(() {

                  });
                },
                itemBuilder: (context,index){
                  return OnBoardongItem(
                    model: OnboardingModel.onboardingPages[index],
                  );
                } ),
          ),
          OnboardingIndicator(currentPageIndex: currentPageIndex,
            pageController:pageController,)
        ],
      ),

    );
  }
}
