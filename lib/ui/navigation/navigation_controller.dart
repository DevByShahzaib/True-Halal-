import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
    selectedScreen = index;
    update();
  }
}
