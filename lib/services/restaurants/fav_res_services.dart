import 'package:true_halal/api_client/api_client.dart';
import 'package:true_halal/models/nearest_restaurants_model.dart';
import 'package:true_halal/utils/api_constants.dart';

class FavResServices {
  static final ApiClient _apiClient = ApiClient();
  static Future? getFavRestaurants() async {
    final response = await _apiClient.callApi(
      // isLoaderNeeded: true,
      endpoint: ApiConstants.favRestaurantCRD,
      method: ApiRequestMethods.get,
    );
    if (response != null) {
      List<NearestRestaurantsModel> favResData = [];
      for (var i in response['data']['data']) {
        favResData.add(NearestRestaurantsModel.fromJson(i));
      }
      return favResData;
    }
    return null;
  }

  static Future? deleteFavRestaurants({required String id}) async {
    final response = await _apiClient.callApi(
      isTokenNeeded: true,
      endpoint: "${ApiConstants.favRestaurantCRD}$id/",
      method: ApiRequestMethods.delete,
    );
    if (response == null) {
      return null;
    }
    return true;
  }

  static Future? addFavRestaurant({required String id}) async {
    final response = await _apiClient.callApi(
      isTokenNeeded: true,
      endpoint: "${ApiConstants.favRestaurantCRD}$id/",
      method: ApiRequestMethods.post,
    );
    if (response != null) {
      return true;
    }
    return null;
  }
}
