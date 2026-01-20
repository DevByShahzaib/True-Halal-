import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/google_map/google_map_controller.dart';
import 'package:true_halal/ui/home/home_controller.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/ui/widgets/custom_checkbox.dart';
import 'package:true_halal/utils/app_colors.dart';
import 'package:true_halal/utils/app_text_styles.dart';

void openCuisineSheet(BuildContext context) {
  final ctr = Get.find<HomeController>();
  showModalBottomSheet(
    context: context,
    // isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.r),
          color: AppColors.fullWhiteColor,
        ),
        height: context.height * 0.6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Cuisines", style: AppTextStyles.pop500black24),
            SizedBox(height: 15.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: ctr.cuisineFilters.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: CustomCheckBox(
                    label: entry.key,
                    value: entry.value,
                  ),
                );
              }).toList(),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Button(
                  title: "Reset",
                  onPressed: () {
                    ctr.cuisineFilters = {
                      "Available Only": false.obs,
                      "On Sale": false.obs,
                      "New Arrival": false.obs,
                      "Popular": false.obs,
                      "Recommended": false.obs,
                    }.obs;
                    Get.back();
                  },
                  width: context.width * 0.45,
                  backgroundColor: AppColors.fullWhiteColor,
                  borderColor: AppColors.greenColor,
                  hasBorder: true,
                  titleTextStyle: AppTextStyles.mont500white16
                      .copyWith(color: AppColors.greenColor),
                ),
                Button(
                  title: "Apply Filters",
                  onPressed: () async {
                    final MyMapController mapCtr =
                        Get.isRegistered<MyMapController>()
                            ? Get.find<MyMapController>()
                            : Get.put(MyMapController());

                    await mapCtr.getNearestResData(
                      cuisineFilters: ctr.cuisineFilters,
                    );

                    Get.back();
                  },
                  width: context.width * 0.45,
                  backgroundColor: AppColors.greenColor,
                  titleTextStyle: AppTextStyles.mont500white16,
                ),
              ],
            )
          ],
        ),
      );
    },
  );
}
