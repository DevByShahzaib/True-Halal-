import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:get/get.dart';
import 'package:true_halal/ui/google_map/google_map_controller.dart';
import 'package:true_halal/ui/home/home_controller.dart';

class MyMapScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Controller inject ho raha hai
    final MyMapController controller = Get.put(MyMapController());

    return WillPopScope(
      onWillPop: () async {
        print("backeeee=========.>>>");
        final HomeController ctr = Get.find<HomeController>();
        ctr.resData = controller.resData;
        print("${controller.resData}=======>>> res data in map view");
        print("${ctr.resData}=======>>> res data in home controller");
        ctr.update();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Verified & Unverified Places"),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.currentPosition.value == null) {
            return const Center(
                child: Text("Location access denied or not found"));
          }

          return GoogleMap(
            onMapCreated: (mapController) =>
                controller.googleMapController = mapController,
            initialCameraPosition: CameraPosition(
              target: controller.currentPosition.value!,
              zoom: 14,
            ),
            myLocationEnabled: true,
            markers: controller.markers,
            polylines: controller.polylines,
            mapType: MapType.normal,
          );
        }),
      ),
    );
  }
}
