
  import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:true_halal/ui/home/home_controller.dart';
import 'package:true_halal/utils/app_colors.dart';
import 'package:true_halal/utils/app_text_styles.dart';
import 'package:true_halal/utils/assets.dart';

Container singleSettingMethod(HomeController ctr, String title,
      {void Function()? onTap}) {
    return Container(
      margin: EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
          // color: AppColors.appThemeColor,
          border: Border(
              bottom:
                  BorderSide(color: AppColors.blackColor.withOpacity(0.4)))),
      child: ListTile(
          onTap: onTap,
          contentPadding: EdgeInsets.all(0),
          title: Text(title),
          subtitle: Text("No cuisines selected",
              style: AppTextStyles.pop400grey8.copyWith(fontSize: 12.sp)),
          trailing:
              Image.asset(Assets.nextPageIcon, width: 18.w, height: 18.h)),
    );
  }