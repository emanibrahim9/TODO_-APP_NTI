import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_colors.dart';
import 'custom_text_btn.dart';

class CustomBtnDesign extends StatelessWidget {
  const CustomBtnDesign({super.key, required this.text, this.onPressed, });
  final String text;
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return  Container(
      width: 331.w,
      height: 48.h,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [ BoxShadow(
            color: AppColors.primary,
            offset: Offset(0, 5),
            spreadRadius: 0,
            blurRadius: 10
        ),],
      ),
      child: Center(
        child: CustomTextBtn(text:text,color: AppColors.white,
          onPressed: onPressed ??   (){},
        ),
      ),
    )
    ;
  }
}
