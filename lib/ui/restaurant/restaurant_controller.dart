import 'package:get/get.dart';
import 'package:true_halal/utils/assets.dart';

class RestaurantController extends GetxController {
  var restaurant = {
    'name': 'Spice Haven',
    'address': '123 OakStreet, Anytown, USA',
    'contact': '(555) 123-2384',
    'hours': 'Mon - Sun: 1:00AM - 8:00PM',
    'cuisine': 'Indian, Pakistani',
    'about': '',
  }.obs;

  // Dummy image paths
  final List<String> imagePaths = [
    Assets.restaurant1,
    Assets.restaurant2,
    Assets.restaurant3,
  ];

  var currentImageIndex = 0.obs;


  void nextImage() {
    currentImageIndex.value = (currentImageIndex.value + 1) % imagePaths.length;
  }

  void previousImage() {
    currentImageIndex.value = (currentImageIndex.value - 1) % imagePaths.length;
    if (currentImageIndex.value < 0) {
      currentImageIndex.value = imagePaths.length - 1;
    }
  }
}
