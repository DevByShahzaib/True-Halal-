import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import 'provenance_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import 'provenance_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import 'provenance_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import 'provenance_controller.dart';

class ProvenanceView extends StatelessWidget {
  ProvenanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provenance Trail', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: GetBuilder<ProvenanceController>(builder: (controller) {
        if (controller.isDataFetch) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.provenanceData.isEmpty) {
          return const Center(child: Text("No Data Found"));
        }

        final batch = controller.provenanceData[0];
        final history = batch.transferHistory ?? [];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBatchInfo(batch),
              const SizedBox(height: 24),

              // Farm
              _buildProcessStep(
                controller,
                title: 'Farm',
                description: 'Received: ${controller.formatDate(history.isNotEmpty ? history[0].acceptedAt : "")}',
                iconPath: Assets.farmIcon,
                transferHash: history.isNotEmpty ? history[0].transferTransactionHash : null,
                acceptHash: history.isNotEmpty ? history[0].acceptTransactionHash : null,
              ),

              // Slaughterhouse
              _buildProcessStep(
                controller,
                title: 'Slaughterhouse',
                description: 'Transferred: ${controller.formatDate(history.isNotEmpty ? history[0].assignedAt : "")}',
                iconPath: Assets.slaughterIcon,
                transferHash: history.isNotEmpty ? history[0].transferTransactionHash : null,
                acceptHash: history.isNotEmpty ? history[0].acceptTransactionHash : null,
              ),

              // Distributor
              _buildProcessStep(
                controller,
                title: 'Distributor',
                description: 'Received: ${controller.formatDate(history.length > 1 ? history[1].acceptedAt : "")}',
                iconPath: Assets.distributorIcon,
                transferHash: history.length > 1 ? history[1].transferTransactionHash : null,
                acceptHash: history.length > 1 ? history[1].acceptTransactionHash : null,
              ),

              // Restaurant
              _buildProcessStep(
                controller,
                title: 'Restaurant',
                description: 'Received: ${controller.formatDate(history.length > 1 ? history[1].acceptedAt : "")}',
                iconPath: Assets.restaurantIcon,
                transferHash: history.length > 1 ? history[1].transferTransactionHash : null,
                acceptHash: history.length > 1 ? history[1].acceptTransactionHash : null,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildBatchInfo(batch) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Batch ID: ${batch.batchNumber ?? 'N/A'}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              _verifiedBadge(),
            ],
          ),
          const SizedBox(height: 8),
          Text.rich(TextSpan(
            text: 'Meat Type: ',
            style: const TextStyle(fontSize: 16),
            children: [
              TextSpan(
                text: batch.animalType ?? 'N/A',
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildProcessStep(
    ProvenanceController controller, {
    required String title,
    required String description,
    required String iconPath,
    String? transferHash,
    String? acceptHash,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            SizedBox(width: 24, height: 24, child: Image.asset(iconPath)),
            Container(width: 2, height: 110, color: Colors.grey[300], margin: const EdgeInsets.symmetric(vertical: 2)),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(description, style: const TextStyle(fontSize: 14, color: Colors.green)),
              const SizedBox(height: 12),
              
              if (transferHash != null && transferHash != "null" && transferHash != "") 
                _blockchainButton("View Transfer on Blockchain", transferHash, controller),
              
              const SizedBox(height: 8),
              
              if (acceptHash != null && acceptHash != "null" && acceptHash != "")
                _blockchainButton("View Acceptance on Blockchain", acceptHash, controller),
              
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _blockchainButton(String label, String hash, ProvenanceController controller) {
    return GestureDetector(
      onTap: () => controller.launchBlockchainUrl(hash),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.link, size: 16, color: Colors.blue),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(color: Colors.blue, fontSize: 13, decoration: TextDecoration.underline)),
        ],
      ),
    );
  }

  Widget _verifiedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(16)),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, color: Colors.white, size: 16),
          SizedBox(width: 4),
          Text('Verified', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}