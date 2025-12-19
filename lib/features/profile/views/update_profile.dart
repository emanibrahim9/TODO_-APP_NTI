import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/widgets/custom_text_form_field.dart';
import 'package:todo_app/core/widgets/custom_btn_design.dart';
import 'package:todo_app/features/auth/views/widgets/flag_header.dart';
import 'package:todo_app/features/profile/views/profile.dart';
import '../../../core/helper/my_navigator.dart';

class UpdateProfile extends StatelessWidget {
  const UpdateProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          FlagHeader(),
          SizedBox(height: 23.h),
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 22),
            child: Column(
              children: [
                CustomTextFormField(
                  controller: TextEditingController(),
                  hintText: "Username",
                  enabled: true,
                ),
                SizedBox(height: 16.h),
                CustomBtnDesign(
                  text: "Save",
                  onPressed: () => MyNavigator.goto(
                    context,
                    const Profile(),
                    type: NavigatorType.pushAndRemoveUntil,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
