import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../utils/app_colors.dart';

class HomeController extends GetxController {
  TextEditingController searchController = TextEditingController();
  List<int> listOfFavFoodItems = [];

  addItemToFav(int foodItem) {
    if (listOfFavFoodItems.contains(foodItem)) {
      listOfFavFoodItems.remove(foodItem);
    } else {
      listOfFavFoodItems.add(foodItem);
    }
    update();
  }

  List listOfSwitches = [true, true, true];

  toggleSwitch(bool isTrue, int index) {
    listOfSwitches[index] = isTrue;
    update();
  }

  final filters = {
    "Available Only": false.obs,
    "On Sale": false.obs,
    "New Arrival": false.obs,
    "Popular": false.obs,
    "Recommended": false.obs,
  }.obs;
}
