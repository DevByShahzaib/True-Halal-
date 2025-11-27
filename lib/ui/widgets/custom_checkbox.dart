import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_colors.dart';

class CustomCheckBox extends StatelessWidget {
  final String label;
  final RxBool value;

  const CustomCheckBox({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return InkWell(
        onTap: () => value.value = !value.value,
        child: Row(
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: value.value ? AppColors.greenColor : Colors.grey,
                  width: 2,
                ),
                color: value.value ? AppColors.greenColor : Colors.transparent,
              ),
              child: value.value
                  ? Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
            SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      );
    });
  }
}
