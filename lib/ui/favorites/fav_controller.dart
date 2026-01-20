import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/models/nearest_restaurants_model.dart';
import 'package:true_halal/services/restaurants/fav_res_services.dart';
import 'package:true_halal/utils/utils.dart';

import '../home/home_controller.dart';

class FavController extends GetxController {
  TextEditingController searchController = TextEditingController();
  int favItemLength = 0;

  List<NearestRestaurantsModel> favResData = [];
  bool isDataFetch = false;

  // 🔹 Fetch Data
  getFavRestaurant() async {
    isDataFetch = true;
    update();

    try {
      final data = await FavResServices.getFavRestaurants();
      if (data != null) {
        favResData.assignAll(data);
      }
    } catch (e) {
      debugPrint("Error fetching favorites: $e");
    } finally {
      isDataFetch = false;
      update();
    }
  }

  // 🔹 Delete and Refresh State
  deleteFavRestaurants({required String id}) async {
    // Show loader while deleting to give feedback to user
    isDataFetch = true;
    update();

    try {
      final response = await FavResServices.deleteFavRestaurants(id: id);
      // Assuming null or a success message indicates a successful delete
      Utils.flushBarSuccessMessage(msg: "Deleted Successfully");

      // Re-fetch the updated list from the server
      await getFavRestaurant();
    } catch (e) {
      debugPrint("Delete Error: $e");
      isDataFetch = false; // Stop loader if error occurs
      update();
    }
  }

  

  @override
  void onInit() {
    getFavRestaurant();
    super.onInit();
  }
}
