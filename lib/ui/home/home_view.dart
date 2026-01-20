import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:true_halal/ui/google_map/google_map_controller.dart';
import 'package:true_halal/ui/google_map/google_map_view.dart';
import 'package:true_halal/ui/home/widgets/open_filter_sheet.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/ui/widgets/custom_textfield.dart';
import 'package:true_halal/utils/app_text_styles.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../restaurant/restaurant_view.dart';
import 'home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller Initialize
    final ctr = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColors.fullWhiteColor,
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// 🔹 Search Bar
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
                  InkWell(
                    onTap: () => openFilterSheet(context),
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      height: 52.h,
                      width: 55.w,
                      decoration: BoxDecoration(
                          color: AppColors.fullWhiteColor,
                          borderRadius: BorderRadius.circular(10.r),
                          border:
                              Border.all(color: AppColors.secondarygreyColor)),
                      child: Image.asset(Assets.filterIcon),
                    ),
                  )
                ],
              ),
              SizedBox(height: 15.h),

              /// 🔹 Map Preview Card
              Stack(
                children: [
                  Container(
                    height: context.width * 0.5,
                    width: context.width * 0.9,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(Assets.worldMapImage),
                            fit: BoxFit.fill),
                        color: AppColors.fullWhiteColor,
                        borderRadius: BorderRadius.circular(10.r)),
                  ),
                  Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: EdgeInsets.all(10.r),
                        height: 50.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 1.5,
                                  color: AppColors.blackColor.withOpacity(0.2),
                                  spreadRadius: 1)
                            ],
                            color: AppColors.fullWhiteColor,
                            borderRadius: BorderRadius.circular(10.r)),
                        child: Image.asset(Assets.googleMapDirectionIcon),
                      )),
                  Positioned(
                    left: 10,
                    bottom: 10,
                    child: Button(
                        width: 100.w,
                        height: 42.h,
                        title: "View Map",
                        onPressed: () => Get.to(MyMapScreen())),
                  )
                ],
              ),
              SizedBox(height: 15.h),

              /// 🔹 Restaurants List Section
              GetBuilder<HomeController>(builder: (_) {
                // Agar data fetch ho raha hai (initial load)
                if (ctr.isDataFetch) {
                  return SizedBox(
                    height: 200.h,
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }

                // Agar list empty hai
                if (ctr.resData.isEmpty) {
                  return Column(
                    children: [
                      SizedBox(
                        height: 250.h,
                        child: Lottie.asset(Assets.noData),
                      ),
                      Text("No Restaurants Found",
                          style: AppTextStyles.pop400grey8),
                    ],
                  );
                }

                return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: ctr.resData.length,
                    itemBuilder: (context, index) {
                      final item = ctr.resData[index];
                      return InkWell(
                        onTap: () =>
                            Get.to(RestaurantView(singleResData: item)),
                        child: Container(
                          padding: EdgeInsets.all(8.h),
                          margin: EdgeInsets.symmetric(vertical: 8.h),
                          decoration: BoxDecoration(
                              color: AppColors.fullWhiteColor,
                              borderRadius: BorderRadius.circular(12.r),
                              boxShadow: [
                                BoxShadow(
                                    color:
                                        AppColors.blackColor.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: const Offset(0, 2))
                              ]),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: item.images != null &&
                                        item.images!.isNotEmpty
                                    ? Image.asset(item.images!.first,
                                        width: 90.w,
                                        height: 90.w,
                                        fit: BoxFit.cover)
                                    : Image.asset(Assets.itemImage,
                                        width: 90.w,
                                        height: 90.w,
                                        fit: BoxFit.cover),
                              ),
                              SizedBox(width: 15.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.name ?? 'No Name',
                                        style: AppTextStyles.pop400black14
                                            .copyWith(
                                                fontWeight: FontWeight.bold)),
                                    Row(
                                      children: [
                                        Text("4.9",
                                            style: AppTextStyles.pop600black10),
                                        const Icon(Icons.star,
                                            size: 12, color: Colors.amber),
                                        SizedBox(width: 5.w),
                                        Text("(4.6k review)",
                                            style: AppTextStyles.pop400grey8),
                                      ],
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      item.address ?? 'No Address Provided',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.pop400lightGrey8,
                                    ),
                                    if (item.verificationStatus == "verified")
                                      Container(
                                        margin: EdgeInsets.only(top: 8.h),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w, vertical: 4.h),
                                        decoration: BoxDecoration(
                                            color: AppColors.greenColor
                                                .withOpacity(0.1),
                                            border: Border.all(
                                                color: AppColors.greenColor),
                                            borderRadius:
                                                BorderRadius.circular(6.r)),
                                        child: Text("Verified",
                                            style: AppTextStyles.pop500green10),
                                      )
                                  ],
                                ),
                              ),

                              /// 🔹 Heart Button
                              InkWell(
                                onTap: () {
                                  ctr.toggleFavState(index);
                                  ctr.addFavRestaurant(
                                      id: item.id.toString(), index: index);
                                },
                                child: Padding(
                                  padding: EdgeInsets.all(8.r),
                                  child: Icon(
                                    Icons.favorite,
                                    color: item.isFav == true
                                        ? AppColors.greenColor
                                        : AppColors.fullWhiteColor,
                                    shadows: [
                                      BoxShadow(
                                          color: AppColors.blackColor
                                              .withOpacity(0.5),
                                          blurRadius: 2,
                                          spreadRadius: 1)
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    });
              }),
            ],
          ),
        ),
      ),
    );
  }
}
