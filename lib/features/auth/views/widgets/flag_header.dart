import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/utils/app_assets.dart';

class FlagHeader extends StatelessWidget {
  const FlagHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
            width: double.infinity,
            height: 298.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20.r),
                bottomRight: Radius.circular(20.r),
              ),
              image: DecorationImage(
                image: AssetImage(AppAssetsImages.flag),
                fit: BoxFit.fill,
              ),
            ),
          );
  }
}