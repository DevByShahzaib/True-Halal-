import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart'; // Browser open karne ke liye
import 'package:true_halal/models/provenance_trail_model.dart';
import 'package:true_halal/services/restaurants/provenance_trail_services.dart';


import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart'; 
import 'package:true_halal/models/provenance_trail_model.dart';
import 'package:true_halal/services/restaurants/provenance_trail_services.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart'; 
import 'package:true_halal/models/provenance_trail_model.dart';
import 'package:true_halal/services/restaurants/provenance_trail_services.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart'; 
import 'package:true_halal/models/provenance_trail_model.dart';
import 'package:true_halal/services/restaurants/provenance_trail_services.dart';

class ProvenanceController extends GetxController {
  bool isDataFetch = false;
  List<ProvenanceTrailModel> provenanceData = [];

  String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return "N/A";
    try {
      DateTime dateTime = DateTime.parse(dateStr);
      return DateFormat('yyyy-MM-dd, hh:mm a').format(dateTime);
    } catch (e) {
      return dateStr;
    }
  }

  // 🟢 Fixed Launch Logic: Avoiding Snackbar & Handling Channel Error
  Future<void> launchBlockchainUrl(String? hash) async {
    if (hash == null || hash == "" || hash == "null") {
      debugPrint("Hash not found");
      return;
    }

    final Uri url = Uri.parse("https://sepolia.etherscan.io/tx/$hash");

    try {
      // mode: LaunchMode.externalApplication browser me kholta hai
      // Isse pehle app ko RESTART zarur karein plugin connect karne ke liye
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint("Could not launch explorer: $e");
    }
  }

  Future<void> getProvenanceTrail({required String resId}) async {
    isDataFetch = true;
    update();
    final data = await ProvenanceTrailServices.getProvenanceTrail(resId: resId);
    if (data != null) {
      provenanceData.assignAll(data);
    }
    isDataFetch = false;
    update();
  }
}