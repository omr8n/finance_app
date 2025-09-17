import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/app_routes.dart';
import '../../core/styling/app_assets.dart';
import '../../core/styling/app_styles.dart';
import '../../core/widgets/primary_outlined_button.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/spacing_widgets.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(
            AppAssets.onBoard,
            width: double.infinity,
            height: 570.h,
            fit: BoxFit.fitWidth,
          ),
          const HeightSpace(21),
          CustomButton(
            width: 331.w,
            height: 56.h,
            onPressed: () {
              GoRouter.of(context).pushNamed(AppRoutes.mainScreen);
            },
            buttonText: "Login",
          ),
          const HeightSpace(15),
          PrimayOutlinedButton(
            width: 331.w,
            height: 56.h,
            onPress: () {
              GoRouter.of(context).pushNamed(AppRoutes.loginScreen);
            },
            buttonText: "Register",
          ),
          const HeightSpace(46),
          Text(
            "Continue as a guest",
            style: AppStyles.black15BoldStyle.copyWith(
              color: const Color(0xff202955),
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}
