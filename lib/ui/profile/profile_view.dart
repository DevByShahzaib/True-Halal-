import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage("assets/profile.jpg"),
                    ),
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.black, shape: BoxShape.circle),
                      child:
                          const Icon(Icons.edit, size: 14, color: Colors.white),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Name
                Obx(() => Text(
                      controller.username.value,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    )),

                // Handle
                Obx(() => Text(
                      controller.handle.value,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    )),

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
