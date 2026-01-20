import 'package:get/get.dart';
import 'package:true_halal/api_client/api_client.dart';
import 'package:true_halal/models/nearest_restaurants_model.dart';
import 'package:true_halal/utils/api_constants.dart';

class NearestResServices {
  static final ApiClient _apiClient = ApiClient();

  static Future<List<NearestRestaurantsModel>?> getNearestResData({
    required String latitude,
    required String longitude,
    RxMap<String, RxBool>? cuisineFilters,
    bool? isHalalCertified,
  }) async {
    print("${cuisineFilters}==============>>>> cuisineFilters in a");
    // 🔹 Extract only TRUE cuisine keys
    final selectedCuisines = cuisineFilters?.entries
        .where((entry) => entry.value.value == true)
        .map((entry) => entry.key.toLowerCase())
        .toList();
    print("${selectedCuisines}==============>>>> selectedCuisines in b");

    final response = await _apiClient.callApi(
      endpoint: ApiConstants.nearestResEndpoint,
      isLoaderNeeded: (selectedCuisines != null && selectedCuisines.isNotEmpty)
          ? true
          : false,
      queryParams: {
        'distance': "100",
        'latitude': latitude,
        'longitude': longitude,
        if (selectedCuisines != null && selectedCuisines.isNotEmpty)
          'cuisine': selectedCuisines.join(','), // 👈 clean format
        if (isHalalCertified == true)
          'is_halal_certified': isHalalCertified.toString()
      },
      method: ApiRequestMethods.get,
    );

    if (response != null) {
      return (response['data']['results'] as List)
          .map((e) => NearestRestaurantsModel.fromJson(e))
          .toList();
    }

    return null;
  }
}
