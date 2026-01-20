import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class Utils {
  static customSnackBar({required String title, required Color color}) {
    return SnackBar(
      showCloseIcon: true,
      content: Text(title,
          style: AppTextStyles.pop600black24
              .copyWith(
                  color: AppColors.blackColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w400)
              .copyWith(color: AppColors.fullWhiteColor)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      duration: const Duration(seconds: 3),
      // animation: CustomSnackBarAnimation().createAnimationController(),
    );
  }

  static flushBarErrorMessage({
    required String msg,
    int duration = 2,
  }) {
    Future.delayed(const Duration(milliseconds: 100), () {
      showFlushbar(
          context: Get.context!,
          flushbar: Flushbar(
            forwardAnimationCurve: Curves.decelerate,
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            padding: EdgeInsets.all(15.r),
            message: msg,
            duration: Duration(seconds: duration),
            flushbarPosition: FlushbarPosition.TOP,
            backgroundColor: Colors.red,
            reverseAnimationCurve: Curves.easeInOut,
            positionOffset: 20,
            messageColor: AppColors.fullWhiteColor,
            borderRadius: BorderRadius.circular(12.r),
            icon: Icon(
              Icons.error_outline,
              size: 20.r,
              color: AppColors.fullWhiteColor,
            ),
            // icon: icon,
          )..show(Get.context!));
    });
  }


   static flushBarSuccessMessage({required String msg}) {
    Future.delayed(const Duration(milliseconds: 100), () {
      showFlushbar(
          context: Get.context!,
          flushbar: Flushbar(
            forwardAnimationCurve: Curves.decelerate,
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            padding: EdgeInsets.all(15.r),
            message: msg,
            messageColor: AppColors.fullWhiteColor,
            duration: const Duration(seconds: 3),
            flushbarPosition: FlushbarPosition.TOP,
            backgroundColor: AppColors.greenColor,
            reverseAnimationCurve: Curves.easeInOut,
            positionOffset: 20,
            borderRadius: BorderRadius.circular(12.r),
            icon: Icon(
              Icons.check_circle,
              size: 20.r,
              color: AppColors.fullWhiteColor,
            ),
            // icon: icon,
          )..show(Get.context!));
    });
  }

  
}


