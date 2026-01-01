import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_task_flutter_developer/widget/customText.dart';

import '../settings/color_settings.dart';
import '../settings/font_setting.dart';
import '../widget/custom_text_for_headings.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Center(
            child: CustomHeadingText(
              text: AppStrings.profile,
              color: AppColors.black,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          SizedBox(height: 12.h),
          Container(
            height: 88,
            width: 400,
            decoration: BoxDecoration(color: Color(0xff0C0C0C)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: Color(0xffF2F2F2)),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: 12.h),
                      CustomText(
                        text: AppStrings.profile,
                        color: AppColors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      CustomText(
                        text: AppStrings.email,
                        color: AppColors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      CustomText(
                        text: AppStrings.number,
                        color: AppColors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0,vertical: 10),
            child: Row(
              children: [
                Icon(Icons.settings_outlined),
                SizedBox(width: 20.w,),
                CustomText(text: AppStrings.setting,
                  color: AppColors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,)
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0,vertical: 10),
            child: Row(
              children: [
                Icon(Icons.video_collection_outlined),
                SizedBox(width: 20.w,),
                CustomText(text: AppStrings.mina,
                  color: AppColors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,)
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0,vertical: 10),
            child: Row(
              children: [
                Icon(Icons.support),
                SizedBox(width: 20.w,),
                CustomText(text: AppStrings.support,
                  color: AppColors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
