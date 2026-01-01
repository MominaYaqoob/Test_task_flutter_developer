import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../componets/sreach_bar.dart';
import '../settings/color_settings.dart';
import '../settings/font_setting.dart';
import '../widget/custom_text_for_headings.dart';
class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Center(child: Center(
            child: CustomHeadingText(
              text: AppStrings.Favourites,
              color: AppColors.black,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
            ),
          ),),
        ),
        body: Column(
          children: [
            SreachBar(),
          ],
        )
    );
  }
}
