import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/utils/app_colors.dart';
import 'package:true_halal/utils/app_text_styles.dart';
import '../../utils/assets.dart';
import 'navigation_controller.dart';

class NavigationView extends StatelessWidget {
  const NavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController controller =
        Get.put(NavigationController(), permanent: true);

    return GetBuilder<NavigationController>(
      builder: (ctr) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: ctr.screens[ctr.selectedScreen],
          ),

          /// ✅ Proper bottom navigation bar placement
          bottomNavigationBar: Container(
            margin: EdgeInsets.only(
              left: 20.w,
              right: 20.w,
              bottom: 15.h,
            ),
            padding: EdgeInsets.symmetric(vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.blackColor,
              borderRadius: BorderRadius.circular(40.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navItem(
                  index: 0,
                  ctr: ctr,
                  icon: Assets.homeIcon,
                  label: "Home",
                ),
                _navItem(
                  index: 1,
                  ctr: ctr,
                  icon: Assets.heartIcon,
                  label: "Favourite",
                ),
                _navItem(
                  index: 2,
                  ctr: ctr,
                  icon: Assets.profileIcon,
                  label: "Profile",
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _navItem({
    required int index,
    required NavigationController ctr,
    required String icon,
    required String label,
  }) {
    final bool isActive = ctr.selectedScreen == index;

    return InkWell(
      onTap: () => ctr.changeNavigation(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            icon,
            width: 24.w,
            height: 24.h,
            color: ((icon != Assets.profileIcon) && isActive)
                ? AppColors.greenColor
                : null,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: isActive
                ? AppTextStyles.mont400green10
                : AppTextStyles.mont400white10,
          ),
        ],
      ),
    );
  }
}

// ---------------- SAMPLE SCREENS ----------------


class Favorites extends StatelessWidget {
  const Favorites({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: Colors.pink.shade100,
      child: const Text(
        "Favorites Screen",
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: Colors.blue.shade100,
      child: const Text(
        "Profile Screen",
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}
