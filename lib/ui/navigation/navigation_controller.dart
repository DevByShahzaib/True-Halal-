import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/favorites/fav_controller.dart';
import 'package:true_halal/ui/home/home_controller.dart'; // Import zaroori hai

import '../favorites/fav_view.dart';
import '../home/home_view.dart';
import '../profile/profile_view.dart';

class NavigationController extends GetxController {
  final List<Widget> screens = const [
    HomeView(),
    FavView(),
    ProfileView(),
  ];

  int selectedScreen = 0;

  void changeNavigation(int index) {
    // 🟢 Agar Favorite Screen par ja rahe hain
    if (index == 1) {
      FavController favController = Get.isRegistered<FavController>()
          ? Get.find<FavController>()
          : Get.put(FavController());
      favController.getFavRestaurant();
    } 
    
    // 🟢 FIXED: Agar Home Screen par ja rahe hain (Data Sync Logic)
    else if (index == 0) {
      if (Get.isRegistered<HomeController>()) {
        // Agar controller pehle se bana hua hai to data refresh karo
        Get.find<HomeController>().fetchInitialData();
      }
    }

    selectedScreen = index;
    update();
  }
}