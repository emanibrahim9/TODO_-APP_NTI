import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';
import 'package:todo_app/features/profile/views/profile.dart';

class Language extends StatelessWidget {
  const Language({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: REdgeInsets.only(top: 30, left: 20),
        child: Column(
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Profile()),
                    );
                  },
                  child: SvgPicture.asset(
                    AppAssetsIcons.arrowLeft,
                    width: 21.r,
                    height: 21.r,
                  ),
                ),

                SizedBox(width: 110.w),
                Text(
                  'Settings',
                  style: TextStyle(
                    fontWeight: AppFontWeight.light,
                    fontSize: 19.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 72.h),
            Row(
              children: [
                Text(
                  "Language",
                  style: TextStyle(
                    fontWeight: AppFontWeight.light,
                    fontSize: 20.sp,
                  ),
                ),
                SizedBox(width: 135.w),
                Container(
                  width: 51.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(5.r),
                      bottomLeft: Radius.circular(5.r),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "AR",
                      style: TextStyle(
                        fontWeight: AppFontWeight.light,
                        fontSize: 20.sp,
                        color: AppColors.blackLight,
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 51.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(5.r),
                      bottomRight: Radius.circular(5.r),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "EN",
                      style: TextStyle(
                        fontWeight: AppFontWeight.light,
                        fontSize: 20.sp,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
