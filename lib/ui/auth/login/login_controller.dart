import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/services/auth_services/auth_services.dart';
import 'package:true_halal/ui/welcome/welcome_view.dart';
import 'package:true_halal/utils/utils.dart';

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

  logIn() async {
    final error = fieldValidation();
    if (error != null) {
      Utils.flushBarErrorMessage(msg: error);
      return;
    }
    final data = await AuthServices.logInRequest(
        email: emailController.text, password: passController.text);
    if (data != null) {
      await Get.offAll(WelcomeView(), transition: Transition.leftToRight);

      Future.delayed(const Duration(milliseconds: 100), () {
        Utils.flushBarSuccessMessage(msg: 'Log in successful');
      });
      clearTextFields();
    }
  }

  fieldValidation() {
    String? error;
    if (emailController.text.isEmpty && passController.text.isEmpty) {
      error = 'All fields are required.';
    } else if (emailController.text.isEmpty) {
      error = 'Email is required.';
    } else if (passController.text.isEmpty) {
      error = 'Password is required.';
    }

    return error;
  }

  clearTextFields() {
    emailController.clear();
    passController.clear();
  }
}
