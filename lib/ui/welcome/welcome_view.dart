import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/utils/app_text_styles.dart';

import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../navigation/navigation_view.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.fullWhiteColor,
      body: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 60.h, horizontal: 60.w),
              child: Column(
                children: [
                  Text("Welcome to", style: AppTextStyles.pop600black24),
                  Image.asset(Assets.splashScreenLogo),
                  Text(
                      "Find halal-certified restaurants with transparent sourcing from farm to table.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.pop500grey14),
                ],
              ),
            ),
            Spacer(),
            Stack(clipBehavior: Clip.none, children: [
              Positioned(
                  child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 35.w),
                child: Image.asset(
                  Assets.welcomeScrenImage1,
                ),
              )),
              Positioned(
                  top: -105, // overflow outside
                  // right: -20,
                  child: Image.asset(
                    Assets.welcomeScrenImage2,
                    width: 450.w,
                    height: 400.h,
                  )),
              Positioned(
                left: 140.w,
                right: 140.w,
                bottom: 10.h,
                child: Button(
                    backgroundColor: AppColors.blackColor,
                    width: 107.w,
                    height: 40.h,
                    title: "Continue",
                    onPressed: () {
                      Get.offAll(NavigationView());
                    }),
              )
            ])
          ],
        ),
      ),
    );
  }
}
