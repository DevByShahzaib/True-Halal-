import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/widgets/button.dart';
import 'package:true_halal/ui/widgets/custom_textfield.dart';
import 'package:true_halal/utils/app_text_styles.dart';

import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../restaurant/restaurant_view.dart';
import '../widgets/custom_checkbox.dart';
import 'home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctr = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    void openCuisineSheet(BuildContext context) {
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
                  children: ctr.filters.entries.map((entry) {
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
                      onPressed: () {},
                      width: context.width * 0.45,
                      backgroundColor: AppColors.fullWhiteColor,
                      borderColor: AppColors.greenColor,
                      hasBorder: true,
                      titleTextStyle: AppTextStyles.mont500white16
                          .copyWith(color: AppColors.greenColor),
                    ),
                    Button(
                      title: "Apply Filters",
                      onPressed: () {},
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

    void openFilterSheet(BuildContext context) {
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
                Text("All Filters", style: AppTextStyles.pop500black24),
                SizedBox(height: 15.h),
                singleSettingMethod(ctr, "Cuisine", onTap: () {
                  openCuisineSheet(context);
                }),
                singleNotificationMethod(ctr, "Zabiha Certified", 0),
                singleNotificationMethod(ctr, "Open Now", 1),
                singleNotificationMethod(ctr, "Favourite", 2),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Button(
                      title: "Reset",
                      onPressed: () {},
                      width: context.width * 0.45,
                      backgroundColor: AppColors.fullWhiteColor,
                      borderColor: AppColors.greenColor,
                      hasBorder: true,
                      titleTextStyle: AppTextStyles.mont500white16
                          .copyWith(color: AppColors.greenColor),
                    ),
                    Button(
                      title: "Apply Filters",
                      onPressed: () {},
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

    return Container(
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
      alignment: Alignment.center,
      color: AppColors.fullWhiteColor,
      child: SingleChildScrollView(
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
                InkWell(
                  onTap: () {
                    openFilterSheet(context);
                  },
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
            SizedBox(height: 10.h),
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
                    right: 5,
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
                  left: 5,
                  bottom: 10,
                  child: Button(
                      width: 100.w,
                      height: 42.h,
                      title: "View Map",
                      onPressed: () {}),
                )
              ],
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: Get.context!.height * 0.533,
              child: ListView.builder(
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Get.to(RestaurantView());
                      },
                      child: Container(
                        padding: EdgeInsets.all(7.h),
                        margin: EdgeInsets.symmetric(vertical: 5.h),
                        height: Get.context!.width * 0.3,
                        width: Get.context!.width * 0.9,
                        decoration: BoxDecoration(
                            color: AppColors.fullWhiteColor,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: [
                              BoxShadow(
                                  color: AppColors.blackColor.withOpacity(0.15),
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
                                      color:
                                          AppColors.greenColor.withOpacity(0.1),
                                      border: Border.all(
                                          color: AppColors.greenColor,
                                          width: 1.5),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Text("Verfied",
                                      style: AppTextStyles.pop500green10),
                                ),
                              ],
                            ),
                            Spacer(),
                            // GetBuilder<HomeController>(builder: (_) {
                            //   return InkWell(
                            //     onTap: () {
                            //       // ctr.toggleFavorite(!ctr.isFavorite);
                            //       ctr.addItemToFav(index);
                            //     },
                            //     child: Icon(
                            //       Icons.favorite,
                            //       color: ctr.listOfFavFoodItems.isNotEmpty
                            //           ? ctr.listOfFavFoodItems[index] == index
                            //               ? Colors.red
                            //               : AppColors.fullWhiteColor
                            //           : AppColors.fullWhiteColor,
                            //       shadows: [
                            //         BoxShadow(
                            //             color: AppColors.blackColor,
                            //             blurRadius: 1,
                            //             spreadRadius: 0.9)
                            //       ],
                            //     ),
                            //   );
                            // })
                            GetBuilder<HomeController>(builder: (_) {
                              return InkWell(
                                onTap: () {
                                  ctr.addItemToFav(index);
                                },
                                child: Icon(
                                  Icons.favorite,
                                  color: ctr.listOfFavFoodItems.contains(index)
                                      ? AppColors.greenColor
                                      : AppColors.fullWhiteColor,
                                  shadows: [
                                    BoxShadow(
                                        color: AppColors.blackColor,
                                        blurRadius: 1,
                                        spreadRadius: 0.9)
                                  ],
                                ),
                              );
                            })
                          ],
                        ),
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }

  Container singleNotificationMethod(
      HomeController ctr, String title, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
          // color: AppColors.appThemeColor,
          border: Border(
              bottom:
                  BorderSide(color: AppColors.blackColor.withOpacity(0.4)))),
      child: ListTile(
        onTap: () {
          ctr.toggleSwitch(!ctr.listOfSwitches[index], index);
        },
        contentPadding: EdgeInsets.all(0),
        title: Text(title),
        trailing: Transform.scale(
          scaleY: 0.7,
          scaleX: 0.8,
          child: GetBuilder<HomeController>(builder: (_) {
            return Switch(
              value: ctr.listOfSwitches[index],
              onChanged: (value) {
                ctr.toggleSwitch(!ctr.listOfSwitches[index], index);
              },
              activeColor: Colors.white,
              activeTrackColor: Colors.green,
              inactiveThumbColor: Colors.grey,
              inactiveTrackColor: Colors.grey.shade400,
            );
          }),
        ),
      ),
    );
  }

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
}
