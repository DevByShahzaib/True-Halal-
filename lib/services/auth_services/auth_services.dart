import 'package:true_halal/api_client/api_client.dart';
import 'package:true_halal/services/storage_services/local_storage_services.dart';
import 'package:true_halal/utils/api_constants.dart';
import 'package:true_halal/utils/app_colors.dart';
import 'package:true_halal/utils/utils.dart';

class AuthServices {
  static final ApiClient _apiClient = ApiClient();

  ////////////////Login Api///////////////////
  static Future? logInRequest(
      {required String email, required String password}) async {
    final response = await _apiClient.callApi(
        endpoint: ApiConstants.logInEndpoint,
        isLoaderNeeded: true,
        isTokenNeeded: false,
        method: ApiRequestMethods.post,
        body: {'email': email, 'password': password});
    if (response != null) {
      LocalStorage.setString(
          LocalStorageKeys.accessTokenKey, response['data']['access']);
      LocalStorage.setString(
          LocalStorageKeys.refreshTokenKey, response['data']['refresh']);
      LocalStorage.setString(
          LocalStorageKeys.userEmail, response['data']['user']['email']);
      if (response['data']['profile']['full_name'] != null)
        LocalStorage.setString(LocalStorageKeys.userName,
            response['data']['profile']['full_name']);

      return response;
    }
    return null;
  }

  static Future? signUpRequest(
      {required String fullName,
      required String email,
      required String password}) async {
    final response = await _apiClient.callApi(
        isLoaderNeeded: true,
        isTokenNeeded: false,
        endpoint: ApiConstants.signUpEndpoint,
        method: ApiRequestMethods.post,
        body: {"full_name": fullName, "email": email, "password": password});
    if (response != null) {
      return response;
    }
    return null;
  }

  static Future? otpVerification(
      {required String email, required String otp}) async {
    final response = await _apiClient.callApi(
        endpoint: ApiConstants.otpVerifyEndpoint,
        method: ApiRequestMethods.post,
        isLoaderNeeded: true,
        isTokenNeeded: false,
        body: {"email": email, "otp": otp});
    if (response['success']) {
      Future.delayed(const Duration(milliseconds: 100), () {
        Utils.flushBarSuccessMessage(msg: response['message']);
      });
      return true;
    }
    return null;
  }
}
