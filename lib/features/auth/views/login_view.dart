import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';
import 'package:todo_app/core/widgets/custom_btn_design.dart';
import 'package:todo_app/core/widgets/custom_svg_wrapper.dart';
import 'package:todo_app/core/widgets/custom_text_btn.dart';
import 'package:todo_app/core/widgets/custom_text_form_field.dart';
import 'package:todo_app/features/auth/cubit/login_cubit/login_cubit.dart';
import 'package:todo_app/features/auth/cubit/login_cubit/login_state.dart';
import 'package:todo_app/features/auth/views/register_view.dart';
import 'package:todo_app/features/auth/views/widgets/flag_header.dart';
import 'package:todo_app/features/home/views/home_new_view.dart';

import '../../../core/helper/my_navigator.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LoginCubit(),
      child: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          var cubit = LoginCubit.get(context);
          return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  children: [
                    FlagHeader(),
                    SizedBox(height: 23.h),
                  ],
                ),
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    children: [
                      CustomTextFormField(
                        controller: cubit.email,
                        prefixIcon: Padding(
                          padding:EdgeInsets.symmetric(horizontal: 16.w),
                          child: IconButton(
                            onPressed: null,
                            icon: CustomSvgWrapper(path: AppAssetsIcons.profile),
                          ),
                        ),
                        hintText: "Username",
                        enabled: true,
                      ),
                      SizedBox(height: 10.h),
                      CustomTextFormField(
                        controller: cubit.password,
                        prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: IconButton(
                            onPressed: null,
                            icon: CustomSvgWrapper(path: AppAssetsIcons.password),
                          ),
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: IconButton(
                            onPressed: cubit.changePasswordVisibility,
                            icon: CustomSvgWrapper(path: cubit.passwordSecure ?AppAssetsIcons.unlock:AppAssetsIcons.lock),
                          ),
                        ),
                        obscureText: cubit.passwordSecure,
                        hintText: "Password",
                        enabled: true,
                      ),
                      SizedBox(height: 23.h),
                      CustomBtnDesign(
                        text: 'Login',
                        onPressed: () => MyNavigator.goto(
                          context,HomeNewView()
                        ),
                      ),
                      SizedBox(height: 42.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don’t Have An Account?     ",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: AppFontWeight.extraLight,
                            ),
                          ),
                          CustomTextBtn(
                            text: "Register",
                            onPressed: () =>
                                MyNavigator.goto(context, RegisterView()),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
        },
      ),
    );
  }
}
