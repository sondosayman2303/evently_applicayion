import 'package:assignment/core/resources/AssetsManager.dart';
import 'package:easy_localization/easy_localization.dart';

class OnboardingModel{
  final String image;
  final String title;
  final String body;

  const OnboardingModel({required this.image,required this.title,required this.body});

  static List<OnboardingModel> onboardingPages =[
    OnboardingModel(
        image: AssetsManager.mobile,
        title: "onboarding1title".tr(),
        body: "onboarding1body".tr()),
    OnboardingModel(
        image: AssetsManager.plans,
        title: "onboarding2title".tr(),
        body: "onboarding2body".tr()),
    OnboardingModel(
        image: AssetsManager.connection,
        title: "onboarding3title".tr(),
        body: "onboarding3body".tr()),
  ];




}