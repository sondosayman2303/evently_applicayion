import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:assignment/core/resources/AssetsManager.dart';
import 'package:assignment/core/resources/ColorsManager.dart';
import 'package:assignment/core/resources/RoutesManager.dart';
import 'package:assignment/core/resources/StringsManager.dart';
import 'package:assignment/core/reusable_components/CustomSwitch.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/cache/prefs_manager.dart';
import '../../../core/reusable_components/CustomButton.dart';


class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  String selectedLanguage ='en';
  String selectedTheme='light';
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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AssetsManager.startLight),
            Spacer(),
            Text("startTitle".tr(),style: TextStyle(
              color: ColorsManager.primaryColor,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),),
            Spacer(),
            Text("startDesc".tr(),style: Theme.of(context).textTheme.bodyMedium,
            ),
            Spacer(),
            Row(
              children: [
                Text("l".tr(),style: TextStyle(
                    fontSize: 20,
                fontWeight: FontWeight.w500,
                color: ColorsManager.primaryColor),),
                Spacer(),
                CustomSwitch(
                    selected: selectedLanguage,
                    values: ['en','ar'],
                    icon1: AssetsManager.us,
                    icon2: AssetsManager.eg,
                    onChanged: (value) {
                      setState(() {
                        selectedLanguage = value;
                      });
                      if(selectedLanguage=="ar"){
                        context.setLocale(Locale("ar"));
                      }else{
                        context.setLocale(Locale("en"));
                      }
                    },
                )
              ],
            ),
            Spacer(),
            Row(
              children: [
                Text("theme".tr(),style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: ColorsManager.primaryColor),),
                Spacer(),
                CustomSwitch(
                  isColoured: true,
                  selected: selectedTheme,
                  values: ['light','dark'],
                  icon1: AssetsManager.sun,
                  icon2: AssetsManager.moon,
                  onChanged:(value){
                    setState(() {
                      selectedTheme= value;
                    });
                  },
                )
              ],
            ),
           Spacer(),
            CustomButton(
              title:"letsStart".tr(),
              onPress:() {
                  Navigator.pushReplacementNamed(
                      context, RoutesManager.onboarding);
              }
            ),


          ],
        ),
      ),
    );
  }
}
