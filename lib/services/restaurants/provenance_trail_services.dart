import 'package:true_halal/api_client/api_client.dart';
import 'package:true_halal/models/provenance_trail_model.dart';

class ProvenanceTrailServices {
  static final ApiClient _apiClient = ApiClient();

  static getProvenanceTrail({required String resId}) async {
    final response = await _apiClient.callApi(
      isLoaderNeeded: true,
      endpoint: "restaurants/$resId/batches/",
      method: ApiRequestMethods.get,
    );
    if (response != null) {
      List<ProvenanceTrailModel> data = [];
      for (var i in response['data']['results']) {
        data.add(ProvenanceTrailModel.fromJson(i));
      }
      return data;
    }
    return null;
  }
}
