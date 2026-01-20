import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/home/home_controller.dart';
import 'package:true_halal/utils/app_colors.dart';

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