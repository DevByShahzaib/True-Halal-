import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/utils/app_colors.dart';

import '../../utils/assets.dart';
import 'spalsh_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctr = Get.put(SpalshScreenController());
    return Scaffold(
      body: Container(
        color: AppColors.fullWhiteColor,
        padding: EdgeInsets.all(30.r),
        alignment: Alignment.center,
        child: Image.asset(Assets.splashScreenLogo),
      ),
    );
  }
}
