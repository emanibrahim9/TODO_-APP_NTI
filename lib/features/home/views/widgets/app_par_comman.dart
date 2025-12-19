import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/features/profile/views/profile.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';

class AppParComman extends StatelessWidget {
  const AppParComman({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Profile(), 
      ),
    );
  },
  child: Container(
    width: 60.r,
    height: 60.r,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      image: DecorationImage(
        image: AssetImage(AppAssetsImages.flag),
        fit: BoxFit.cover,
      ),
    ),
  ),
),

        Padding(
          padding: const EdgeInsets.only(top: 11.0, left: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello!",
                style: TextStyle(
                  fontWeight: AppFontWeight.light,
                  fontSize: 12.sp,
                  color: AppColors.blackLight,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                "Eman Ibrahim",
                style: TextStyle(
                  fontWeight: AppFontWeight.light,
                  fontSize: 16.sp,
                  color: AppColors.blackLight,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
