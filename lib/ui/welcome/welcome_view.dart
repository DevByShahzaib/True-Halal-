import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/navigation/navigation_view.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/utils/app_colors.dart';
import 'package:true_halal/utils/app_text_styles.dart';
import 'package:true_halal/utils/assets.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.fullWhiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          // 🟢 Added to prevent RenderFlex overflow
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// 🔹 Top Content
              Padding(
                padding: EdgeInsets.symmetric(vertical: 60.h, horizontal: 60.w),
                child: Column(
                  children: [
                    Text("Welcome to", style: AppTextStyles.pop600black24),
                    Image.asset(Assets.splashScreenLogo),
                    SizedBox(height: 10.h), // Optional spacing
                    Text(
                      "Find halal-certified restaurants with transparent sourcing from farm to table.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.pop500grey14,
                    ),
                  ],
                ),
              ),

              SizedBox(height: context.height * 0.07),

              /// 🔹 Bottom Section
              // Changed Expanded to SizedBox to work inside SingleChildScrollView
              // This preserves your Stack effect and overlapping images
              SizedBox(
                height: 520.h,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 35.w),
                        child: Image.asset(Assets.welcomeScrenImage1),
                      ),
                    ),
                    Positioned(
                      top: -90.h, // Your specific effect preserved
                      left: 0,
                      right: 0,
                      child: Image.asset(
                        Assets.welcomeScrenImage2,
                        width: 450.w,
                        height: 400.h,
                      ),
                    ),
                    Positioned(
                      bottom: 20.h,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Button(
                          backgroundColor: AppColors.blackColor,
                          width: 107.w,
                          height: 40.h,
                          title: "Continue",
                          onPressed: () {
                            Get.offAll(const NavigationView());
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
