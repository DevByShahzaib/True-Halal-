import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/ui/widgets/custom_textfield.dart';
import 'package:true_halal/utils/app_text_styles.dart';
import 'package:true_halal/utils/utils.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../welcome/welcome_view.dart';
import '../signup/signup_view.dart';
import 'login_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctr = Get.isRegistered<LoginController>()
        ? Get.find<LoginController>()
        : Get.put(LoginController());
    return Scaffold(
      backgroundColor: AppColors.fullWhiteColor,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Text(
              "Login",
              style: AppTextStyles.pop500black24,
            ),
            // SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(Assets.loginLogo),
                    // SizedBox(height: 30),
                    CustomTextField(
                        controller: ctr.emailController,
                        hintText: "Enter Email id"),
                    SizedBox(height: 20),
                    GetBuilder<LoginController>(builder: (_) {
                      return CustomTextField(
                          obscureText: ctr.isVisible,
                          suffixIcon: InkWell(
                            onTap: () {
                              ctr.isVisible = !ctr.isVisible;
                              ctr.update();
                            },
                            child: Icon(
                              ctr.isVisible == true
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: ctr.isVisible == true
                                  ? AppColors.greenColor
                                  : AppColors.greyColor,
                            ),
                          ),
                          controller: ctr.passController,
                          hintText: "Password");
                    }),
                    SizedBox(height: 20),
                    Button(
                        title: "Login",
                        onPressed: () {
                          // ScaffoldMessenger.of(context).showSnackBar(
                          //     Utils.customSnackBar(
                          //         title: "Email and Password are required",
                          //         color: Colors.red));
                          Get.offAll(WelcomeView());
                        }),
                    SizedBox(height: 15),
                    Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        onTap: () {
                          Get.to(() => SignupView());
                        },
                        child: RichText(
                            text: TextSpan(
                                text: "Don’t have an account? ",
                                style: AppTextStyles.pop400grey14,
                                children: [
                              TextSpan(
                                  text: "Sign Up",
                                  style: AppTextStyles.pop400green14)
                            ])),
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            "OR",
                            style: AppTextStyles.pop500black16,
                          ),
                        ),
                        const Expanded(
                          child: Divider(
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Button(
                        isIcon: Image.asset(Assets.googleIcon, width: 28.w),
                        hasBorder: true,
                        borderColor: AppColors.blackColor,
                        backgroundColor: AppColors.fullWhiteColor,
                        title: "Continue with Google",
                        titleTextStyle: AppTextStyles.pop500black16,
                        onPressed: () {}),
                    SizedBox(height: 5),
                    Button(
                        isIcon: Image.asset(Assets.facebookIcon, width: 16.w),
                        hasBorder: true,
                        borderColor: AppColors.blueColor,
                        backgroundColor: AppColors.blueColor,
                        title: "Continue with Facebook",
                        onPressed: () {})
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
