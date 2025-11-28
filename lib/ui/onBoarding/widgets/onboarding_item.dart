import 'package:assignment/core/resources/ColorsManager.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../core/models/onboarding_models/onboarding_model.dart';

class OnBoardongItem extends StatelessWidget {
  final OnboardingModel model;
  const OnBoardongItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [Expanded(child: Center(child: Image.asset(model.image))),
          SizedBox(height: 44),
          AutoSizeText(model.title,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: ColorsManager.primaryColor,
                letterSpacing: 0,),
              maxLines: 7,
              overflow: TextOverflow.ellipsis
          ),
          SizedBox(height: 44,),
          AutoSizeText(model.body,
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,

          ),
          SizedBox(height: 93,),


        ],),
    );
  }
}

