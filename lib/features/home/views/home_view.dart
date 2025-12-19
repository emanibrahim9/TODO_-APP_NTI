import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';
import 'package:todo_app/core/widgets/container_comman.dart';
import 'package:todo_app/core/widgets/custom_svg_wrapper.dart';
import 'package:todo_app/features/home/views/widgets/app_par_comman.dart';

import 'package:todo_app/features/home/views/widgets/paper_plus.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppParComman(),
                  SizedBox(height: 34.h),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    //text padding
                    padding: REdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 18,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your today’s tasks\n almost done!',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: AppFontWeight.regular,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '80',
                                    style: TextStyle(
                                      fontSize: 40.sp,
                                      color: AppColors.white,
                                    ),
                                  ),

                                  TextSpan(
                                    text: '%',

                                    style: TextStyle(
                                      fontSize: 24.sp,

                                      color: AppColors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                foregroundColor: AppColors.primary,
                                backgroundColor: AppColors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                              ),
                              onPressed: () {
                                print("next view");
                              },
                              child: Text(
                                "View Tasks",
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: AppFontWeight.regular,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 26.h),
                  Row(
                    children: [
                      Text(
                        "In Progress",
                        style: TextStyle(
                          fontWeight: AppFontWeight.light,
                          fontSize: 14.sp,
                          color: AppColors.blackLight,
                        ),
                      ),
                      SizedBox(width: 20.w),
                      Container(
                        width: 22.w,
                        height: 23.h,
                        decoration: BoxDecoration(
                          color: AppColors.lightGreen,
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: Center(
                          child: Text(
                            "5",
                            style: TextStyle(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 23.h),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ContainerComman(
                          color: AppColors.black,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 16,
                              top: 17,
                              right: 13,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Work Task",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: AppFontWeight.regular,
                                        color: AppColors.white,
                                      ),
                                    ),
                                    Spacer(),
                                    Container(
                                      width: 22.w,
                                      height: 22.h,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(
                                          5.r,
                                        ),
                                      ),
                                      child: Center(
                                        child: CustomSvgWrapper(
                                          path: AppAssetsIcons.taskIcon,
                                          width: 12.w,
                                          height: 12.h,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.h),

                                Text(
                                  "Add New Features",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: AppFontWeight.regular,
                                    color: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        ContainerComman(
                          color: AppColors.sky,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 16,
                              top: 13,
                              right: 14,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Personal Task",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: AppFontWeight.regular,
                                        color: AppColors.grey,
                                      ),
                                    ),
                                    Spacer(),
                                    Container(
                                      width: 22.w,
                                      height: 22.h,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(
                                          5.r,
                                        ),
                                      ),
                                      child: Center(
                                        child: CustomSvgWrapper(
                                          path: AppAssetsIcons.person,
                                          width: 12.w,
                                          height: 12.h,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.h),

                                Text(
                                  "Improve my English skills\n by trying to speek",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: AppFontWeight.light,
                                    color: AppColors.blackLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        ContainerComman(
                          color: AppColors.lightBink,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 16,
                              top: 13,
                              right: 14,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Home Task",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: AppFontWeight.regular,
                                        color: AppColors.grey,
                                      ),
                                    ),
                                    Spacer(),
                                    Container(
                                      width: 22.w,
                                      height: 22.h,
                                      decoration: BoxDecoration(
                                        color: AppColors.bink,
                                        borderRadius: BorderRadius.circular(
                                          5.r,
                                        ),
                                      ),
                                      child: Center(
                                        child: CustomSvgWrapper(
                                          path: AppAssetsIcons.home,
                                          width: 12.w,
                                          height: 12.h,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 9.h),
                                Text(
                                  "Add new feature for Do It\n app and commit it",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: AppFontWeight.light,
                                    color: AppColors.blackLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 26.h),
                  Text(
                    "Task Groups",
                    style: TextStyle(
                      fontWeight: AppFontWeight.light,
                      fontSize: 14.sp,
                      color: AppColors.blackLight,
                    ),
                  ),
                  SizedBox(height: 23.h),
                  TasksGroupsContainerAll(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 14,
                        bottom: 14,
                        left: 16,
                        right: 20,
                      ),
                      child: Row(
                        children: [
                          MyContainer1(
                            color: AppColors.sky,
                            child: Center(
                              child: CustomSvgWrapper(
                                path: AppAssetsIcons.personalTask,
                                width: 19.w,
                                height: 21.h,
                              ),
                            ),
                          ),
                          SizedBox(width: 11.w),
                          Text(
                            "Personal Task",
                            style: TextStyle(
                              fontWeight: AppFontWeight.light,
                              fontSize: 14.sp,
                              color: AppColors.blackLight,
                            ),
                          ),
                          Spacer(),
                          MyContainer2(
                            color: AppColors.lightGreen,
                            child: Center(
                              child: Text(
                                "5",
                                style: TextStyle(color: AppColors.primary),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 23.h),
                  TasksGroupsContainerAll(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 14,
                        bottom: 14,
                        left: 16,
                        right: 20,
                      ),
                      child: Row(
                        children: [
                          MyContainer1(
                            color: AppColors.lightBink,
                            child: Center(
                              child: CustomSvgWrapper(
                                path: AppAssetsIcons.home,
                                width: 19.w,
                                height: 20.h,
                                color: AppColors.bink,
                              ),
                            ),
                          ),
                          SizedBox(width: 11.w),
                          Text(
                            "Home Task",
                            style: TextStyle(
                              fontWeight: AppFontWeight.light,
                              fontSize: 14.sp,
                              color: AppColors.blackLight,
                            ),
                          ),
                          Spacer(),
                          MyContainer2(
                            color: AppColors.lightBink,
                            child: Center(
                              child: Text(
                                "3",
                                style: TextStyle(color: AppColors.bink),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 23.h),
                  TasksGroupsContainerAll(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 14,
                        bottom: 14,
                        left: 16,
                        right: 20,
                      ),
                      child: Row(
                        children: [
                          MyContainer1(
                            color: AppColors.black,
                            child: Center(
                              child: CustomSvgWrapper(
                                path: AppAssetsIcons.taskIcon,
                                width: 19.w,
                                height: 21.h,
                              ),
                            ),
                          ),
                          SizedBox(width: 11.w),
                          Text(
                            "Work Task",
                            style: TextStyle(
                              fontWeight: AppFontWeight.light,
                              fontSize: 14.sp,
                              color: AppColors.blackLight,
                            ),
                          ),
                          Spacer(),
                          MyContainer2(
                            color: AppColors.black,
                            child: Center(
                              child: Text(
                                "1",
                                style: TextStyle(color: AppColors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 41.h),
                  PaperPlus(
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
