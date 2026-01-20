import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:true_halal/services/storage_services/local_storage_services.dart';
import 'package:true_halal/utils/app_colors.dart';

// import '../shared_prefrences/local_storage.dart';
// import '../utils/api_constants.dart';
import 'dart:convert';
import '../utils/api_constants.dart';
import '../utils/common_functions.dart';

class ApiClient {
  Future<dynamic> callApi({
    required String endpoint,
    String? externalUrl,
    required ApiRequestMethods method,
    Map<String, String>? queryParams,
    Map<String, String>? headers,
    Object? body,
    bool isTokenNeeded = true,
    bool isLoaderNeeded = false,
  }) {
    headers = headers ?? {};
    final url;
    if (externalUrl == null) {
      url = Uri.https(ApiConstants.baseUrl, endpoint, queryParams);
    } else {
      print(externalUrl);
      url = Uri.parse(externalUrl);
    }
    print("url ======> $url");
    print("Body ======> $body");
    String? encodedBody;
    if (method == ApiRequestMethods.post ||
        method == ApiRequestMethods.put ||
        method == ApiRequestMethods.patch ||
        method == ApiRequestMethods.delete) {
      encodedBody = jsonEncode(body ?? {});
    }
    headers['Content-Type'] = 'application/json';

    if (isTokenNeeded) {
      print(
          '${LocalStorage.getString(LocalStorageKeys.accessTokenKey)} =======> access');
      print(
          '${LocalStorage.getString(LocalStorageKeys.guestTokenKey)} =======> guest');
      if (LocalStorage.getString(LocalStorageKeys.guestTokenKey) != null) {
        final token = LocalStorage.getString(LocalStorageKeys.guestTokenKey);
        headers['Authorization'] = 'Token $token';
      } else if (LocalStorage.getString(LocalStorageKeys.accessTokenKey) !=
          null) {
        final token = LocalStorage.getString(LocalStorageKeys.accessTokenKey);
        headers['Authorization'] = 'Bearer $token';
      }
    }
    print("Headers ======> $headers");
    late Future<http.Response> response;
    switch (method) {
      case ApiRequestMethods.get:
        response = http.get(url, headers: headers);
        break;
      case ApiRequestMethods.post:
        response = http.post(url, headers: headers, body: encodedBody);
        break;
      case ApiRequestMethods.put:
        response = http.put(url, headers: headers, body: encodedBody);
        break;
      case ApiRequestMethods.patch:
        response = http.patch(url, headers: headers, body: encodedBody);
        break;
      case ApiRequestMethods.delete:
        response = http.delete(url, headers: headers, body: encodedBody);
        break;
      default:
        const Text('No such Case defined');
    }
    print('$response==========> see here');
    return handleResponse(
      response: response,
      endpoint: endpoint,
      isLoaderNeeded: isLoaderNeeded,
    );
  }

  Future<dynamic> handleResponse({
    required Future<http.Response> response,
    required bool isLoaderNeeded,
    required String endpoint,
  }) async {
    try {
      if (isLoaderNeeded) loader();

      final res = await response;
      if (isLoaderNeeded) Get.back();

      var decoded = utf8.decode(res.bodyBytes);

      print("${res.body} =======> response");

      // Initialize decodedBody as null
      dynamic decodedBody;

      // Only decode the response body if it's not empty
      if (res.body.isNotEmpty) {
        try {
          decodedBody = jsonDecode(decoded);
        } catch (e) {
          print('Error decoding response: $e');
          errorDialog('Invalid JSON response from the server.');
          return null; // Exit early if JSON decoding fails
        }
      } else {
        print('Response body is empty');
      }

      // Check the status code for success
      if (res.statusCode >= 200 && res.statusCode < 300) {
        // Return decodedBody if it's not null, otherwise return empty map/object
        return decodedBody ?? {};
      } else {
        print('${res.statusCode} ===========> statsu codee');
        print('$endpoint =======? endpoint');
        if (res.statusCode == 401 && endpoint != ApiConstants.logInEndpoint) {
          LocalStorage.remove(LocalStorageKeys.accessTokenKey);
          LocalStorage.remove(LocalStorageKeys.refreshTokenKey);
          print("token has been expired");
          // tokenExpireDialog();
          return;
        } else if (decodedBody != null && decodedBody is Map) {
          if (decodedBody.containsKey('error')) {
            if (decodedBody["error"] is Map) {
              if (decodedBody["error"]["details"] != null) {
                errorDialog(decodedBody['error']['details'].toString());
              } else if (decodedBody["error"]["message"] != null) {
                errorDialog(decodedBody['error']['message'].toString());
              } else {
                errorDialog(decodedBody['error'].toString());
              }
            } else {
              errorDialog(decodedBody['error'].toString());
            }
          } else if (decodedBody.containsKey('detail')) {
            errorDialog(decodedBody['detail']);
          } else {
            errorDialog(decodedBody.toString());
          }
        } else if (decodedBody is List) {
          errorDialog(decodedBody[0]);
        } else {
          errorDialog('An error occurred. Status code: ${res.statusCode}');
        }
      }
    } catch (e) {
      print('Error in api client catch ======> $e');
    }

    return null;
  }

  static Future<dynamic> loader() {
    return Get.dialog(AlertDialog(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        content: Center(
            child: CircularProgressIndicator(
          color: AppColors.blackColor,
        ))));
  }

  Future<dynamic> errorDialog(String decodedBody, {String title = "Error"}) {
    return Get.dialog(AlertDialog(
      title: Text(title),
      content: Text(decodedBody),
    ));
  }
}

enum ApiRequestMethods { get, post, put, delete, patch }
