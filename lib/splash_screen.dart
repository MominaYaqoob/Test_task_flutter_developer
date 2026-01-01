import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_task_flutter_developer/settings/color_settings.dart';
import 'package:test_task_flutter_developer/settings/font_setting.dart';
import 'package:test_task_flutter_developer/settings/images_setting.dart';
import 'package:test_task_flutter_developer/widget/customText.dart';
import 'package:test_task_flutter_developer/widget/custom_text_for_headings.dart';
import 'home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(
      const Duration(seconds: 3),
      () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImagesPath.SplashScreen,
            fit: BoxFit.fitHeight,
            height: 857.h,
          ),
          Column(
            children: [
              SizedBox(height: 130.h),
              Center(
                child: CustomHeadingText(
                  text: AppStrings.splashScreen,
                  color: AppColors.black,
                  fontSize: 50.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Spacer(),
              Center(
                child: CustomText(
                  text: AppStrings.splashScreen1,
                  color: AppColors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 20.h),
              Center(
                child: CustomText(
                  text: AppStrings.splashScreen2,
                  color: AppColors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ],
      ),
    );
  }
}
