import 'dart:async';

import 'package:get/get.dart';
import 'package:true_halal/services/storage_services/local_storage_services.dart';
import 'package:true_halal/ui/navigation/navigation_view.dart';

import '../auth/login_signup_screen/login_signup_view.dart';

class SpalshScreenController extends GetxController {
  @override
  void onInit() {
    Timer(Duration(seconds: 2), () {
      if (LocalStorage.getString(LocalStorageKeys.accessTokenKey) != null) {
        print(
            "${LocalStorage.getString(LocalStorageKeys.accessTokenKey)} =======>> access token");
        Get.offAll(() => NavigationView());
      } else {
        Get.offAll(() => LoginSignupView());
      }
    });
    super.onInit();
  }
}
