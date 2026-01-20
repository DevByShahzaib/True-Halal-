import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:true_halal/models/nearest_restaurants_model.dart';
import 'package:true_halal/ui/provenance_trail/provenance_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_styles.dart';
import '../provenance_trail/provenance_view.dart';
import 'restaurant_controller.dart';

class RestaurantView extends StatelessWidget {
  final NearestRestaurantsModel singleResData;
  final RestaurantController controller = Get.put(RestaurantController());

  RestaurantView({super.key, required this.singleResData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Restaurant Details',
            style: AppTextStyles.pop600black24
                .copyWith(color: AppColors.fullWhiteColor)),
        backgroundColor: Colors.black,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        // padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Slider
            _buildImageSlider(),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.all(13.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Restaurant Name
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        // controller.restaurant['name']!,
                        singleResData.name ?? '',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: 70.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25.r),
                            border: Border.all(
                                color: singleResData.verificationStatus ==
                                        "verified"
                                    ? AppColors.greenColor
                                    : Colors.red),
                            color: AppColors.greyColor.withOpacity(0.15)),
                        child: Text(
                          singleResData.verificationStatus ?? '',
                          style: singleResData.verificationStatus == "verified"
                              ? AppTextStyles.mont400green10
                              : AppTextStyles.mont400green10
                                  .copyWith(color: Colors.red),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20.h),
                  InkWell(
                      onTap: () async {
                        final proCtr = Get.isRegistered<ProvenanceController>()
                            ? Get.find<ProvenanceController>()
                            : Get.put(ProvenanceController());

                        await proCtr.getProvenanceTrail(
                            resId: singleResData.id.toString());
                        Get.to(ProvenanceView());
                      },
                      child: Text("View Provenance Trail",
                          style: AppTextStyles.pop400grey14
                              .copyWith(decoration: TextDecoration.underline))),
                  SizedBox(height: 20.h),

                  // Overview Section
                  _buildSectionTitle('Overview'),
                  const SizedBox(height: 16),

                  _buildDetailRow('Address:', singleResData.address ?? ''),
                  _buildDetailRow(
                      'Contact:', singleResData.contactEmail ?? '---'),
                  _buildDetailRow('Hours:', controller.restaurant['hours']!),
                  _buildDetailRow(
                      'Cuisine:', singleResData.cuisine?.join(", ") ?? ''),

                  const SizedBox(height: 16),
                  _buildSectionTitle('About:'),
                  const SizedBox(height: 8),
                  Container(
                    height: 1,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 8),
                  Text("""${singleResData.description ?? '----'}""",
                      style:
                          AppTextStyles.pop400grey8.copyWith(fontSize: 10.sp))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildImageSlider() {
    return Stack(
      children: [
        // Image Container
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey[300], // Placeholder color
          ),
          child: Obx(() => Image.asset(
                controller.imagePaths[controller.currentImageIndex.value],
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback widget if image fails to load
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.restaurant,
                        size: 50,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
              )),
        ),

        // Navigation Arrows
        Positioned(
          left: 4,
          top: 0,
          bottom: 0,
          child: IconButton(
            onPressed: controller.previousImage,
            icon: Icon(
              Icons.chevron_left,
              color: Colors.white,
              size: 45.w,
            ),
            style: IconButton.styleFrom(backgroundColor: Colors.transparent),
          ),
        ),

        Positioned(
          right: 4,
          top: 0,
          bottom: 0,
          child: IconButton(
            onPressed: controller.nextImage,
            icon: Icon(
              Icons.chevron_right,
              color: Colors.white,
              size: 45.w,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
            ),
          ),
        ),

        // Dots Indicator
        Positioned(
          bottom: 8,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              controller.imagePaths.length,
              (index) => Obx(() => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: controller.currentImageIndex.value == index
                          ? Colors.white
                          : Colors.white54,
                    ),
                  )),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
