import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_task_flutter_developer/settings/color_settings.dart';

class CustomHeadingText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxlines;
  TextDecoration? textDecoration;
  final bool? softWrap;


  CustomHeadingText(
      {super.key,
        this.fontWeight,
        this.fontSize,
        this.textDecoration,
        required this.text,
        this.textAlign,
        this.maxlines,
        this.softWrap,
        this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      overflow: TextOverflow.visible,
      softWrap: softWrap ?? false,
      text,
      textAlign: textAlign ?? TextAlign.start,
      style: GoogleFonts.playfairDisplay(
        color: color ?? AppColors.black,
        fontSize: fontSize,
        fontWeight: fontWeight,
        decoration: textDecoration,
      ),
    );
  }
}