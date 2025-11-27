import 'package:get/get.dart';

import '../setting/setting_view.dart';

class ProfileController extends GetxController {
  final username = "Ayema Faisal".obs;
  final handle = "@kat".obs;

  void onSettings() {
    Get.to(SettingsView());
  }

  void onAbout() {
    // TODO: Navigate to About page
  }

  void onLogout() {
    // TODO: Logout Logic
  }
}
