import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:true_halal/ui/favorites/fav_controller.dart';
import 'package:true_halal/ui/restaurant/restaurant_view.dart';
import 'package:true_halal/utils/utils.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/assets.dart';
import '../home/home_controller.dart';
import '../widgets/custom_textfield.dart';

class FavView extends StatelessWidget {
  const FavView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize/Find Controller
    final ctr = Get.isRegistered<FavController>()
        ? Get.find<FavController>()
        : Get.put(FavController());

    // final homeCtr = Get.find<HomeController>();
    // ctr.favItemLength = homeCtr.listOfFavFoodItems.length;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
      alignment: Alignment.center,
      color: AppColors.fullWhiteColor,
      child: Column(
        children: [
          /// 🔹 Search Section
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextField(
                  width: 320.w,
                  suffixIcon: const Icon(Icons.search),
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

          /// 🔹 List Section
          GetBuilder<FavController>(
            builder: (_) {
              // Show loader during initial fetch OR during deletion
              if (ctr.isDataFetch) {
                return const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              // Show empty state if no data
              if (ctr.favResData.isEmpty) {
                return Expanded(
                    child: SizedBox(
                        height: context.height * 0.5,
                        width: 200,
                        child: Lottie.asset(Assets.emptyCart)));
              }

              return Expanded(
                child: ListView.builder(
                    itemCount: ctr.favResData.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = ctr.favResData[index];
                      return InkWell(
                        onTap: () {
                          Get.to(RestaurantView(
                              singleResData: ctr.favResData[index]));
                        },
                        child: Container(
                          padding: EdgeInsets.all(7.h),
                          margin: EdgeInsets.symmetric(vertical: 5.h),
                          height: context.width * 0.3,
                          width: context.width * 0.9,
                          decoration: BoxDecoration(
                              color: AppColors.fullWhiteColor,
                              borderRadius: BorderRadius.circular(10.r),
                              boxShadow: [
                                BoxShadow(
                                    color:
                                        AppColors.blackColor.withOpacity(0.15),
                                    spreadRadius: 1.5,
                                    blurRadius: 1.5,
                                    offset: const Offset(0, 1))
                              ]),
                          child: Row(
                            children: [
                              Image.asset(Assets.itemImage),
                              SizedBox(width: 20.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name ?? '-',
                                      style: AppTextStyles.pop400black14),
                                  Row(
                                    children: [
                                      Text("4.9",
                                          style: AppTextStyles.pop600black10),
                                      SizedBox(width: 5.w),
                                      Text("(4.6k review)",
                                          style: AppTextStyles.pop400grey8),
                                    ],
                                  ),
                                  SizedBox(height: 5.h),
                                  SizedBox(
                                      width: context.width * 0.5,
                                      child: Text(
                                          maxLines: 2,
                                          item.address ?? '-',
                                          style: AppTextStyles.pop400lightGrey8
                                              .copyWith(
                                                  overflow:
                                                      TextOverflow.ellipsis))),
                                  SizedBox(height: 10.h),
                                  item.verificationStatus == "verified"
                                      ? Container(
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
                                          child: Text("Verified",
                                              style:
                                                  AppTextStyles.pop500green10),
                                        )
                                      : const SizedBox()
                                ],
                              ),
                              const Spacer(),
                              InkWell(
                                  onTap: () {
                                    // This triggers the delete + refresh logic
                                    ctr.deleteFavRestaurants(
                                        id: item.id.toString());
                                  },
                                  child: Icon(Icons.favorite,
                                      color: AppColors.greenColor))
                            ],
                          ),
                        ),
                      );
                    }),
              );
            },
          )
        ],
      ),
    );
  }
}
