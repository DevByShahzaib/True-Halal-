import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:true_halal/ui/auth/login/login_view.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/ui/widgets/custom_textfield.dart';
import 'package:true_halal/utils/app_text_styles.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../utils/utils.dart';
import 'verification_controller.dart';

class VerificationView extends StatelessWidget {
  const VerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctr = Get.isRegistered<VerificationController>()
        ? Get.find<VerificationController>()
        : Get.put(VerificationController());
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
                  "Verification",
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
                    SizedBox(height: 25),
                    Text(
                      "Please Enter The 4 Digit Verification Code Sent to inboxayema@gmail.com",
                      style: AppTextStyles.pop400grey14,
                    ),
                    Image.asset(Assets.verificationLogo),
                    SizedBox(height: 15),
                    SizedBox(
                      height: 65.h,
                      width: 300.w,
                      child: Pinput(
                        controller: TextEditingController(),
                        length: 4,
                        cursor: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: VerticalDivider(
                            thickness: 1,
                            color: AppColors.blueColor,
                          ),
                        ),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                        ],
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        defaultPinTheme: PinTheme(
                            width: 75,
                            height: 75,
                            textStyle: AppTextStyles.pop500black16,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppColors.greyColor.withOpacity(0.3),
                                width: 1,
                              ),
                            )),
                        focusedPinTheme: PinTheme(
                            textStyle: AppTextStyles.pop500black24,
                            width: 75,
                            height: 75,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppColors.greyColor,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.greyColor.withOpacity(0.5),
                                  spreadRadius: 0,
                                  blurRadius: 60,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            )),
                        errorPinTheme: PinTheme(
                            width: 75,
                            height: 75,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppColors.greyColor,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.greyColor,
                                  spreadRadius: 0,
                                  blurRadius: 60,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            )),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    TextButton(
                        onPressed: () {},
                        child: Text("Resend Code",
                            style: AppTextStyles.pop400green14.copyWith(
                                fontSize: 14.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.greenColor))),
                    SizedBox(height: 50.h),
                    Button(
                        title: "Continue",
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                              Utils.customSnackBar(
                                  title: "Favorite feature is not working",
                                  color: Colors.red));
                        })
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
