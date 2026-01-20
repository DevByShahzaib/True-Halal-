import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/services/auth_services/auth_services.dart';
import 'package:true_halal/ui/auth/login/login_view.dart';

class VerificationController extends GetxController {
  TextEditingController otpController = TextEditingController();

  otpVerification({required String email}) async {
    final response = await AuthServices.otpVerification(otp: otpController.text,email: email);
    if (response == true) {
      Get.offAll(LoginView());
    }
  }
}
