import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import 'provenance_controller.dart';

class ProvenanceView extends StatelessWidget {
  final ProvenanceController controller = Get.put(ProvenanceController());

  ProvenanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Provenance Trail',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Batch Information
            _buildBatchInfo(),
            const SizedBox(height: 24),

            // Process Steps
            _buildProcessStep(
                'Farm',
                'Received: ${controller.batchData['farmReceived']}',
                Assets.farmIcon),
            _buildProcessStep(
                'Slaughterhouse',
                'Transferred: ${controller.batchData['slaughterhouseTransferred']}',
                Assets.slaughterIcon),
            _buildProcessStep(
              'Distributor',
              'Received: ${controller.batchData['distributorReceived']}',
              Assets.distributorIcon,
            ),
            _buildProcessStep(
                'Restaurant',
                'Received: ${controller.batchData['restaurantReceived']}',
                Assets.restaurantIcon),

            const SizedBox(height: 24),

            // View Transaction Link
            GestureDetector(
              onTap: controller.viewTransactionSnippet,
              child: const Text(
                'View on chain Transaction Snippet',
                style: TextStyle(
                  color: Colors.green,
                  decoration: TextDecoration.underline,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBatchInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Batch ID: ${controller.batchData['batchId']}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text.rich(
                TextSpan(
                  text: 'Meat Type: ',
                  style: const TextStyle(fontSize: 16),
                  children: [
                    TextSpan(
                      text: controller.batchData['meatType'],
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified, color: Colors.white, size: 16),
                SizedBox(width: 4),
                Text(
                  'Verified',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessStep(String title, String description, String iconPath) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon and Vertical Line Container
        Column(
          children: [
            Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                    // color: Colors.green,
                    // shape: BoxShape.circle,
                    ),
                child: Image.asset(iconPath)),
            Container(
              width: 2,
              height: 40,
              color: Colors.grey[300],
              margin: const EdgeInsets.symmetric(vertical: 2),
            ),
          ],
        ),
        const SizedBox(width: 16),

        // Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // Changed to black
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.green, // Subtitles in green color
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}
