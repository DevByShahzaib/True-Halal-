import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/app_colors.dart';
import '../account/account_view.dart';
import '../security/security_view.dart';
import 'notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationController());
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
        body: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              singleNotificationMethod(controller, "Enable Notifications")
            ],
          ),
        ));
  }

  Container singleNotificationMethod(NotificationController ctr, String title) {
    return Container(
      margin: EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
          // color: AppColors.appThemeColor,
          border: Border(
              bottom:
                  BorderSide(color: AppColors.blackColor.withOpacity(0.4)))),
      child: ListTile(
        onTap: () {
          ctr.isSwitch = !ctr.isSwitch;
          ctr.update();
        },
        contentPadding: EdgeInsets.all(0),
        title: Text(title),
        trailing: Transform.scale(
          scaleY: 0.7,
          scaleX: 0.8,
          child: GetBuilder<NotificationController>(builder: (_) {
            return Switch(
              value: ctr.isSwitch,
              onChanged: (value) {
                ctr.isSwitch = !ctr.isSwitch;
                ctr.update();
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
}
