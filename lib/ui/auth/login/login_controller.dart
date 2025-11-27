import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  TextEditingController passController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isVisible = false;

  @override
  void onInit() {
    passController.clear();
    emailController.clear();
    super.onInit();
  }
}
