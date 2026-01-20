import 'package:get/get.dart';
import 'package:true_halal/dialogs/logout_dialog.dart';
import 'package:true_halal/services/storage_services/local_storage_services.dart';
import 'package:true_halal/ui/auth/login/login_view.dart';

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
    logoutDialog();
  }
}
