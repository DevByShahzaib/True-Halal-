import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/auth/login/login_view.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/ui/widgets/custom_textfield.dart';
import 'package:true_halal/utils/app_text_styles.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../utils/utils.dart';
import '../verification/verification_view.dart';
import 'signup_controller.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctr = Get.isRegistered<SignupController>()
        ? Get.find<SignupController>()
        : Get.put(SignupController());
    return Scaffold(
      backgroundColor: AppColors.fullWhiteColor,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Row(
              children: [
                InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child:
                        Icon(CupertinoIcons.back, color: AppColors.greenColor)),
                SizedBox(width: 10),
                Text(
                  "Signup",
                  style: AppTextStyles.pop500black24,
                ),
              ],
            ),
            // SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(Assets.signupLogo),
                    SizedBox(height: 10),
                    CustomTextField(
                        controller: ctr.nameController, hintText: "Full Name"),
                    SizedBox(height: 10),
                    CustomTextField(
                        controller: ctr.emailController,
                        hintText: "Enter Email"),
                    SizedBox(height: 10),
                    GetBuilder<SignupController>(builder: (_) {
                      return CustomTextField(
                          obscureText: ctr.isVisible1,
                          suffixIcon: InkWell(
                            onTap: () {
                              ctr.isVisible1 = !ctr.isVisible1;
                              ctr.update();
                            },
                            child: Icon(
                              ctr.isVisible1 == true
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: ctr.isVisible1 == true
                                  ? AppColors.greyColor
                                  : AppColors.greenColor,
                            ),
                          ),
                          controller: ctr.passController,
                          hintText: "Password");
                    }),
                    SizedBox(height: 10),
                    GetBuilder<SignupController>(builder: (_) {
                      return CustomTextField(
                          obscureText: ctr.isVisible2,
                          suffixIcon: InkWell(
                            onTap: () {
                              ctr.isVisible2 = !ctr.isVisible2;
                              ctr.update();
                            },
                            child: Icon(
                              ctr.isVisible2 == true
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: ctr.isVisible2 == true
                                  ? AppColors.greyColor
                                  : AppColors.greenColor,
                            ),
                          ),
                          controller: ctr.confirmPassController,
                          hintText: "Confirm Password");
                    }),
                    SizedBox(height: 20),
                    Button(
                        title: "Sign Up",
                        onPressed: () {
                          ctr.signUpRequest();
                          // ScaffoldMessenger.of(context).showSnackBar(
                          //     Utils.customSnackBar(
                          //         title: "Email and Password are required",
                          //         color: Colors.red));
                          // Get.to(VerificationView());
                        }),
                    SizedBox(height: 25),
                    Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        onTap: () {
                          Get.to(() => LoginView());
                        },
                        child: RichText(
                            text: TextSpan(
                                text: "Already have An Account? ",
                                style: AppTextStyles.pop400grey14,
                                children: [
                              TextSpan(
                                  text: "Login",
                                  style: AppTextStyles.pop400green14)
                            ])),
                      ),
                    ),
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
