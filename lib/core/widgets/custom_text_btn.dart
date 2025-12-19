import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';

class CustomTextBtn extends StatelessWidget {
  const CustomTextBtn({
    required this.text,
    this.onPressed,
    super.key,
    this.color,
  });

  final String text;
  final Color? color;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: AppFontWeight.light,
          color: color,
        ),
      ),
    );
  }
}
