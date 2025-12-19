import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/utils/app_colors.dart';

class ContainerComman extends StatelessWidget {
  const ContainerComman({super.key, this.color, this.child});

  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 95.h,
      width: 234.w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: child,
    );
  }
}

class TasksGroupsContainerAll extends StatelessWidget {
  const TasksGroupsContainerAll({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 63.h,
      width: 335.w,

      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColors.white,
            offset: Offset(0, 4),
            blurRadius: 32,
          ),
        ],

        color: AppColors.white,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: child,
    );
  }
}
class MyContainer1 extends StatelessWidget {
  const MyContainer1({super.key, this.color, this.child});

  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35.h,
      width: 35.w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: child,
    );
  }
}
class MyContainer2 extends StatelessWidget {
  const MyContainer2({super.key, this.color, this.child});

  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 23.h,
      width: 22.w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: child,
    );
  }
}

