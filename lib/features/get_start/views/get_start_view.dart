import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/helper/my_navigator.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';
import 'package:todo_app/core/widgets/custom_btn_design.dart';
import 'package:todo_app/core/widgets/custom_svg_wrapper.dart';
import 'package:todo_app/features/auth/views/login_view.dart';

class GetStartView extends StatelessWidget {
  const GetStartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 90, bottom: 71),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              CustomSvgWrapper(
                path: AppAssetsIcons.start,
                height: 342.h,
                width: 301.w,
              ),
              SizedBox(height: 60.h),
              Center(
                child: Text(
                  "Welcome To\nDo It !",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: AppFontWeight.regular,
                    color: AppColors.blackLight,
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Center(
                child: Text(
                  "Ready to conquer your tasks? Let's Do\n It together.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: AppFontWeight.medium,
                    color: AppColors.grey,
                  ),
                ),
              ),
              SizedBox(height: 56.h),
              CustomBtnDesign(
                text: "Let's Start",
                onPressed: () => MyNavigator.goto(
                  context,
                  LoginView(),
                  type: NavigatorType.pushAndRemoveUntil,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
