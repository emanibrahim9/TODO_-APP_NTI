import 'package:flutter/material.dart';
import 'package:todo_app/features/home/views/widgets/app_par_comman.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';
import 'package:todo_app/core/widgets/custom_svg_wrapper.dart';
import 'package:todo_app/features/home/views/widgets/paper_plus.dart';

class HomeNewView extends StatelessWidget {
  const HomeNewView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              AppParComman(),
              Padding(
                padding: const EdgeInsets.only(top: 143, left: 77, right: 76),
                child: Text(
                  "There are no tasks yet,\nPress the button\n To add New Task",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: AppFontWeight.light,
                    color: AppColors.blackLight,
                  ),
                ),
              ),
              SizedBox(height: 39.h),
              CustomSvgWrapper(
                path: AppAssetsIcons.noTasks,
                height: 224.7.h,
                width: 304.95,
              ),
              SizedBox(height: 147.h),
              PaperPlus(
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
