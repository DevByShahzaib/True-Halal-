import 'package:get/get.dart';

class ProvenanceController extends GetxController {
  var batchData = {
    'batchId': '560',
    'meatType': 'Chicken',
    'farmReceived': '453.6 kgs',
    'slaughterhouseTransferred': '431.6 kgs',
    'distributorReceived': '431.6 kgs',
    'restaurantReceived': '408.2 kgs',
  }.obs;

  void viewTransactionSnippet() {
    // Implement transaction snippet view logic
    Get.snackbar('Transaction', 'Viewing transaction snippet');
  }
}