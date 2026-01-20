import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:true_halal/models/nearest_restaurants_model.dart';
import 'package:true_halal/services/restaurants/fav_res_services.dart';
import 'package:true_halal/ui/google_map/google_map_controller.dart';
import 'package:true_halal/utils/utils.dart';

class HomeController extends GetxController {
  TextEditingController searchController = TextEditingController();
  List<NearestRestaurantsModel> resData = [];
  bool isDataFetch = false;

  @override
  void onInit() {
    super.onInit();
    // Jab pehli baar app khule tab loader ke saath data aye
    fetchInitialData(showLoader: true);
  }

  // Updated Data Fetch Logic
  Future<void> fetchInitialData({bool showLoader = false}) async {
    if (showLoader) {
      isDataFetch = true;
      update();
    }

    try {
      final MyMapController mapCtr = Get.isRegistered<MyMapController>()
          ? Get.find<MyMapController>()
          : Get.put(MyMapController());

      // Map controller refresh call
      await mapCtr.getNearestResData();

      // Home ki list ko refresh karo
      resData.assignAll(mapCtr.resData);
    } catch (e) {
      debugPrint("Error syncing home data: $e");
    } finally {
      isDataFetch = false;
      update(); // UI update lazmi hai
    }
  }

  // Locally toggle favorite for instant feedback
  toggleFavState(int index) {
    if (resData[index].isFav == true) {
      resData[index].isFav = false;
    } else {
      resData[index].isFav = true;
    }
    update();
  }

  // Add to Favorite and Sync Data
  Future<void> addFavRestaurant(
      {required String id, required int index}) async {
    final response = await FavResServices.addFavRestaurant(id: id);

    if (response != null) {
      Utils.flushBarSuccessMessage(msg: "Added Successfully");
      // Add karne ke baad bhi list refresh karlo background mein
      fetchInitialData(showLoader: false);
    } else {
      // Fail hone par heart reset
      toggleFavState(index);
    }
  }

  // --- Filter & Switches ---
  List listOfSwitches = [false, true, true];
  toggleSwitch(bool isTrue, int index) {
    listOfSwitches[index] = isTrue;
    update();
  }

  RxMap<String, RxBool> cuisineFilters = {
    "Available Only": false.obs,
    "On Sale": false.obs,
    "New Arrival": false.obs,
    "Popular": false.obs,
    "Recommended": false.obs,
  }.obs;
}
