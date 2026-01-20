import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/services/storage_services/local_storage_services.dart';
import '../../utils/app_colors.dart';
import 'profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return SafeArea(
      child: Container(
        color: AppColors.fullWhiteColor, // Background shown in screenshot
        width: double.infinity,
        height: double.infinity,

        child: Center(
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Avatar

                CircleAvatar(
                  radius: 45,
                  child: Icon(Icons.person, size: 50.r),
                ),

                const SizedBox(height: 12),

                // Name
                Text(
                  // controller.username.value,
                  LocalStorage.getString(LocalStorageKeys.userName) ??
                      "Shahzaib Khan",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Handle
                Text(
                  LocalStorage.getString(LocalStorageKeys.userEmail) ??
                      "Shahzaib@uok.com",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 20),

                // Settings Tile
                menuTile(
                  title: "Settings",
                  onTap: controller.onSettings,
                ),

                menuTile(
                  title: "About Us",
                  onTap: controller.onAbout,
                ),

                menuTile(
                  title: "Logout",
                  onTap: controller.onLogout,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget menuTile({required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.black12),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(title, style: const TextStyle(fontSize: 14)),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
