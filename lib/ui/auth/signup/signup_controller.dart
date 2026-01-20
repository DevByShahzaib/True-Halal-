import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/services/auth_services/auth_services.dart';
import 'package:true_halal/ui/auth/login/login_view.dart';
import 'package:true_halal/ui/auth/verification/verification_view.dart';
import 'package:true_halal/ui/welcome/welcome_view.dart';
import 'package:true_halal/utils/utils.dart';

class SignupController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  bool isVisible1 = true;
  bool isVisible2 = true;

  signUpRequest() async {
    String? error = fieldValidations();
    if (error != null) {
      Utils.flushBarErrorMessage(msg: error);
      return;
    }
    final data = await AuthServices.signUpRequest(
        fullName: nameController.text,
        email: emailController.text,
        password: passController.text);
    if (data['success']) {
      Get.to(VerificationView(email: emailController.text));
      Future.delayed(const Duration(milliseconds: 100), () {
        Utils.flushBarSuccessMessage(msg: 'SignUp in successful');
      });
      clearTextFields();
    }
  }

  fieldValidations() {
    String? error;
    if (nameController.text.isEmpty &&
        emailController.text.isEmpty &&
        passController.text.isEmpty &&
        confirmPassController.text.isEmpty) {
      error = "All fields are required";
    } else if (passController.text != confirmPassController.text) {
      error = "Password fields must be same";
    }
    return error;
  }

  clearTextFields() {
    nameController.clear();
    emailController.clear();
    passController.clear();
    confirmPassController.clear();
  }
}
