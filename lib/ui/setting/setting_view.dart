import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/notifications/notification_view.dart';
import '../account/account_view.dart';
import '../delete_account/delete_account_view.dart';
import '../security/security_view.dart';
import 'setting_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          settingsTile(
            title: "Account",
            subtitle: "Change Username, Email",
            onTap: () {
              Get.to(AccountView());
            },
          ),
          settingsTile(
            title: "Security",
            subtitle: "Change Password",
            onTap: () {
              Get.to(SecurityView());
            },
          ),
          settingsTile(
            title: "Notification",
            subtitle: "Popup Notifications",
            onTap: () {
              Get.to(NotificationView());
            },
          ),
          settingsTile(
            title: "Delete Account",
            subtitle: "Delete the current account",
            titleColor: Colors.red,
            onTap: () {
              Get.to(DeleteAccountView());
            },
          ),
        ],
      ),
    );
  }

  Widget settingsTile({
    required String title,
    required String subtitle,
    Color titleColor = Colors.black,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.black12),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: titleColor),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
