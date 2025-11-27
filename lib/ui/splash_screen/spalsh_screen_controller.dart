import 'dart:async';

import 'package:get/get.dart';

import '../auth/login_signup_screen/login_signup_view.dart';

class SpalshScreenController extends GetxController {
  @override
  void onInit() {
    Timer(Duration(seconds: 2), () {
      Get.offAll(() => LoginSignupView());
    });
    super.onInit();
  }
}
