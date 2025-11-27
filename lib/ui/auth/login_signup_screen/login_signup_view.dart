import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/utils/app_text_styles.dart';
import 'package:true_halal/utils/assets.dart';

import '../../../utils/app_colors.dart';
import '../login/login_view.dart';
import '../signup/signup_view.dart';

class LoginSignupView extends StatelessWidget {
  const LoginSignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(Assets.loginSignupBgScreen),
                fit: BoxFit.fill)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
                padding: EdgeInsets.all(60.r),
                child: Image.asset(Assets.trueHalalLogo)),
            // Spacer(),
            Column(
              children: [
                SizedBox(
                  width: context.width * 0.7,
                  child: Text("Authenticate with your Web3 wallet to continue",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.pop500white14),
                ),
                SizedBox(height: 22.h),
                Button(
                    title: "Login",
                    onPressed: () {
                      Get.to(LoginView());
                    }),
                SizedBox(height: 10.h),
                Button(
                    title: "Signup",
                    onPressed: () {
                      Get.to(SignupView());
                    },
                    backgroundColor: AppColors.blackColor),
                SizedBox(height: 10.h),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
