import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todo_app/core/helper/my_navigator.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/widgets/custom_btn_design.dart';
import 'package:todo_app/core/widgets/custom_text_form_field.dart';
import 'package:todo_app/features/home/views/home_new_view.dart';
import 'package:todo_app/features/home/views/widgets/app_par_comman.dart';
import 'package:todo_app/features/profile/views/change_password.dart';
import 'package:todo_app/features/profile/views/language.dart';
import 'package:todo_app/features/profile/views/update_profile.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppParComman(),
          Padding(
            padding: REdgeInsets.only(top: 20, left: 20, right: 20),
            child: Column(
              children: [
                SizedBox(height: 37.h),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const UpdateProfile()),
                    );
                  },
                  child: CustomTextFormField(
                    controller: TextEditingController(text: "Profile"),
                    enabled: false,
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => UpdateProfile()),
                          );
                        },
                        child: SvgPicture.asset(
                          AppAssetsIcons.profile,
                          width: 21.r,
                          height: 21.r,
                        ),
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => UpdateProfile()),
                          );
                        },
                        child: SvgPicture.asset(
                          AppAssetsIcons.arrowRight,
                          width: 21.r,
                          height: 21.r,
                        ),
                      ),
                    ),
                    hintText: "",
                  ),
                ),

                SizedBox(height: 25.h),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ChangePassword()),
                    );
                  },
                  child: CustomTextFormField(
                    controller: TextEditingController(text: "Change Password"),
                    enabled: false,
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ChangePassword()),
                          );
                        },
                        child: SvgPicture.asset(
                          AppAssetsIcons.password,
                          width: 21.r,
                          height: 21.r,
                        ),
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ChangePassword()),
                          );
                        },
                        child: SvgPicture.asset(
                          AppAssetsIcons.arrowRight,
                          width: 21.r,
                          height: 21.r,
                        ),
                      ),
                    ),
                    hintText: "",
                  ),
                ),

                SizedBox(height: 25.h),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const Language()),
                    );
                  },
                  child: CustomTextFormField(
                    controller: TextEditingController(text: "Settings"),
                    enabled: false,
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Language()),
                          );
                        },
                        child: SvgPicture.asset(
                          AppAssetsIcons.setting,
                          width: 21.r,
                          height: 21.r,
                        ),
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Language()),
                          );
                        },
                        child: SvgPicture.asset(
                          AppAssetsIcons.arrowRight,
                          width: 21.r,
                          height: 21.r,
                        ),
                      ),
                    ),
                    hintText: "",
                  ),
                ),

                SizedBox(height: 80.h),
                CustomBtnDesign(
                  text: "Back to Home",
                  onPressed: () => MyNavigator.goto(
                    context,
                    HomeNewView(),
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
