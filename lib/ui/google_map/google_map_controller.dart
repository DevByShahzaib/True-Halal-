import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:true_halal/models/nearest_restaurants_model.dart';
import 'package:true_halal/services/restaurants/nearest_res_services.dart';
import 'package:flutter/material.dart';

class MyMapController extends GetxController {
  GoogleMapController? googleMapController;

  var currentPosition = Rxn<LatLng>();
  var markers = <Marker>{}.obs;
  var polylines = <Polyline>{}.obs;
  var isLoading = true.obs;
  List<NearestRestaurantsModel> resData = [];

  @override
  void onInit() {
    super.onInit();
    checkLocationSettings();
  }

  Future<void> checkLocationSettings() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.back();
        return;
      }
    }
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      currentPosition.value = LatLng(position.latitude, position.longitude);
      await getNearestResData();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getNearestResData(
      {RxMap<String, RxBool>? cuisineFilters, bool? isHalalCertified}) async {
    if (currentPosition.value != null) {
      print(
          "${cuisineFilters} ================>>>>  cuisineFilters final check controller ");
      final data = await NearestResServices.getNearestResData(
        isHalalCertified: isHalalCertified,
          cuisineFilters: cuisineFilters,
          latitude: currentPosition.value!.latitude.toString(),
          longitude: currentPosition.value!.longitude.toString());

      if (data != null) {
        resData = data;
        createMarkersAndRoutes();
      }
    }
  }

  void createMarkersAndRoutes() {
    Set<Marker> tempMarkers = {};
    Set<Polyline> tempPolylines = {};

    // Current Location Marker (Blue)
    tempMarkers.add(
      Marker(
        markerId: const MarkerId('current'),
        position: currentPosition.value!,
        infoWindow: const InfoWindow(title: 'Current Location'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );

    for (var res in resData) {
      try {
        String? pointString = res.location
            ?.replaceAll("SRID=4326;POINT (", "")
            .replaceAll(")", "");

        if (pointString != null) {
          List<String> coords = pointString.split(" ");
          double lng = double.parse(coords[0]);
          double lat = double.parse(coords[1]);
          LatLng restaurantLatLng = LatLng(lat, lng);

          // Logic for Pin Color based on verification_status
          double pinColor = (res.verificationStatus == "verified")
              ? BitmapDescriptor.hueGreen
              : BitmapDescriptor.hueRed;

          tempMarkers.add(
            Marker(
              markerId: MarkerId(res.id.toString()),
              position: restaurantLatLng,
              infoWindow: InfoWindow(
                title: res.name,
                snippet:
                    "Status: ${res.verificationStatus?.toUpperCase()} | Dist: ${res.distance}",
              ),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                  pinColor), // Dynamic Color
            ),
          );

          tempPolylines.add(
            Polyline(
              polylineId: PolylineId("route_${res.id}"),
              points: [currentPosition.value!, restaurantLatLng],
              color: (res.verificationStatus == "verified")
                  ? Colors.green.withOpacity(0.4)
                  : Colors.red.withOpacity(0.4),
              width: 3,
            ),
          );
        }
      } catch (e) {
        debugPrint("Error parsing: $e");
      }
    }
    markers.assignAll(tempMarkers);
    polylines.assignAll(tempPolylines);
  }
}
