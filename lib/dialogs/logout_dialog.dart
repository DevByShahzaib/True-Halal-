import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/auth/login/login_view.dart';
import 'package:true_halal/ui/home/home_controller.dart';
import 'package:true_halal/utils/app_colors.dart';
import 'package:true_halal/utils/app_text_styles.dart';
import 'package:true_halal/utils/utils.dart';
import '../services/storage_services/local_storage_services.dart';

logoutDialog() {
  return Get.defaultDialog(
    barrierDismissible: false,
    title: 'Logout',
    titleStyle: AppTextStyles.pop400black14.copyWith(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
    ),
    titlePadding: EdgeInsets.only(top: 20.h),
    contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
    backgroundColor: AppColors.fullWhiteColor,
    content: Column(
      children: [
        SizedBox(height: 8.h),
        Text(
          'Are you sure you want to logout?',
          textAlign: TextAlign.center,
          style: AppTextStyles.pop400black14.copyWith(fontSize: 12.sp),
        ),
        SizedBox(height: 20.h),

        /// 🔘 Buttons Row
        Row(
          children: [
            /// ❌ Cancel Button
            Expanded(
              child: InkWell(
                onTap: () => Get.back(),
                child: Container(
                  height: 36.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.blackColor),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Center(
                    child: Text(
                      'Cancel',
                      style: AppTextStyles.pop400black14.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: 12.w),

            /// 🚪 Logout Button
            Expanded(
              child: InkWell(
                onTap: () {
                  LocalStorage.remove(LocalStorageKeys.accessTokenKey);
                  LocalStorage.remove(LocalStorageKeys.refreshTokenKey);
                  Get.delete<HomeController>(force: true);
                  Get.offAll(const LoginView());
                  Future.delayed(const Duration(milliseconds: 100), () {
                    Utils.flushBarSuccessMessage(msg: 'Log out successful');
                  });
                },
                child: Container(
                  height: 36.h,
                  decoration: BoxDecoration(
                    color: AppColors.blackColor,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Center(
                    child: Text(
                      'Logout',
                      style: AppTextStyles.pop400black14.copyWith(
                        color: AppColors.fullWhiteColor,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
      ],
    ),
  );
}
