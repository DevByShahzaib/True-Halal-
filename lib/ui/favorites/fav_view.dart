import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:true_halal/ui/favorites/fav_controller.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/assets.dart';
import '../home/home_controller.dart';
import '../widgets/custom_textfield.dart';

class FavView extends StatelessWidget {
  const FavView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctr = Get.isRegistered<FavController>()
        ? Get.find<FavController>()
        : Get.put(FavController());
    final homeCtr = Get.find<HomeController>();
    ctr.favItemLength = homeCtr.listOfFavFoodItems.length;
    ctr.update();
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
      alignment: Alignment.center,
      color: AppColors.fullWhiteColor,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextField(
                  width: 320.w,
                  suffixIcon: Icon(Icons.search),
                  fillColor: AppColors.fullWhiteColor,
                  controller: ctr.searchController,
                  hintText: "Search Location"),
              SizedBox(width: 10.w),
              Container(
                padding: EdgeInsets.all(12.r),
                height: 52.h,
                width: 55.w,
                decoration: BoxDecoration(
                    color: AppColors.fullWhiteColor,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: AppColors.secondarygreyColor)),
                child: Image.asset(Assets.filterIcon),
              )
            ],
          ),
          SizedBox(height: 10.h),
          ctr.favItemLength == 0
              ? SizedBox(
                  height: context.height * 0.5,
                  width: 200,
                  child: Lottie.asset(Assets.emptyCart))
              : SizedBox(
                  height: Get.context!.height * 0.782,
                  child: ListView.builder(
                      itemCount: ctr.favItemLength,
                      itemBuilder: (index, context) {
                        return Container(
                          padding: EdgeInsets.all(7.h),
                          margin: EdgeInsets.symmetric(vertical: 5.h),
                          height: Get.context!.width * 0.3,
                          width: Get.context!.width * 0.9,
                          decoration: BoxDecoration(
                              color: AppColors.fullWhiteColor,
                              borderRadius: BorderRadius.circular(10.r),
                              boxShadow: [
                                BoxShadow(
                                    color:
                                        AppColors.blackColor.withOpacity(0.15),
                                    spreadRadius: 1.5,
                                    blurRadius: 1.5,
                                    offset: Offset(0, 1))
                              ]),
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(Assets.itemImage),
                              SizedBox(width: 20.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Halal Eats",
                                      style: AppTextStyles.pop400black14),
                                  Row(
                                    children: [
                                      Text("4.9",
                                          style: AppTextStyles.pop600black10),
                                      SizedBox(width: 5.w),
                                      Text("*****"),
                                      SizedBox(width: 5.w),
                                      Text("(4.6k review)",
                                          style: AppTextStyles.pop400grey8),
                                    ],
                                  ),
                                  Text("2.3km New York, NY, USA",
                                      style: AppTextStyles.pop400lightGrey8),
                                  SizedBox(height: 10.h),
                                  Container(
                                    alignment: Alignment.center,
                                    width: 100.w,
                                    height: 30.h,
                                    decoration: BoxDecoration(
                                        color: AppColors.greenColor
                                            .withOpacity(0.1),
                                        border: Border.all(
                                            color: AppColors.greenColor,
                                            width: 1.5),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Text("Verfied",
                                        style: AppTextStyles.pop500green10),
                                  ),
                                ],
                              ),
                              Spacer(),
                              Icon(Icons.favorite, color: AppColors.greenColor)
                            ],
                          ),
                        );
                      }),
                )
        ],
      ),
    );
  }
}
