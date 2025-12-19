import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';
import 'package:todo_app/core/widgets/custom_btn_design.dart';
import 'package:todo_app/core/widgets/custom_svg_wrapper.dart';
import 'package:todo_app/core/widgets/custom_text_btn.dart';
import 'package:todo_app/core/widgets/custom_text_form_field.dart';
import 'package:todo_app/features/auth/cubit/register_cubit/register_cubit.dart';
import 'package:todo_app/features/auth/cubit/register_cubit/register_state.dart';
import 'package:todo_app/features/auth/views/login_view.dart';
import 'package:todo_app/features/auth/views/widgets/flag_header.dart';
import '../../../core/helper/my_navigator.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => RegisterCubit(),
      child: BlocBuilder<RegisterCubit,RegisterState>(
        builder: (context, state) {
          var cubit = RegisterCubit.get(context);
          return Scaffold(
            body: Column(
              children: [
                Column(
                  children: [
                    FlagHeader(),
                    SizedBox(height: 23.h),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22.0.w),
                  child: Column(
                    children: [
                      CustomTextFormField(
                        controller: cubit.username,
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: CustomSvgWrapper(
                            path: AppAssetsIcons.profile,
                            width: 24.r,
                            height: 24.r,
                          ),
                        ),
                        hintText: "Username",
                        enabled: true,
                      ),
                      SizedBox(height: 10.h),
                      CustomTextFormField(
                        controller: cubit.password,
                        obscureText: cubit.passwordSecure,
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: SvgPicture.asset(
                            AppAssetsIcons.password,
                            width: 24.r,
                            height: 24.r,
                          ),
                        ),
                        suffixIcon: GestureDetector(
                          onTap: () => cubit.changePasswordVisibility(),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: SvgPicture.asset(
                              cubit.passwordSecure
                                  ? AppAssetsIcons.unlock
                                  : AppAssetsIcons.lock,
                              width: 24.r,
                              height: 24.r,
                            ),
                          ),
                        ),
                        hintText: "Password",
                        enabled: true,
                      ),
                      SizedBox(height: 10.h),
                      CustomTextFormField(
                        controller: cubit.confirmPassword,
                        obscureText: cubit.confirmPasswordSecure,
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: SvgPicture.asset(
                            AppAssetsIcons.password,
                            width: 24.r,
                            height: 24.r,
                          ),
                        ),
                        suffixIcon: GestureDetector(
                          onTap: () => cubit.changeConfirmPasswordVisibility(),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: SvgPicture.asset(
                              cubit.confirmPasswordSecure
                                  ? AppAssetsIcons.unlock
                                  : AppAssetsIcons.lock,
                              width: 24.r,
                              height: 24.r,
                            ),
                          ),
                        ),
                        hintText: "Confirm Password",
                        enabled: true,
                      ),
                      SizedBox(height: 23.h),
                      CustomBtnDesign(
                        text: 'Register',
                        onPressed: () => MyNavigator.goto(
                          context,
                          LoginView(),
                          type: NavigatorType.pushAndRemoveUntil,
                        ),
                      ),
                      SizedBox(height: 42.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already Have An Account?     ",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: AppFontWeight.extraLight,
                            ),
                          ),
                          CustomTextBtn(
                            text: "Login",
                            onPressed: () =>
                                MyNavigator.goto(context, LoginView()),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
