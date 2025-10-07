import 'package:aayurveda/common/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyle {
  static TextStyle outfit({double? fontSize, FontWeight? fontWeight, Color? color}) =>
      GoogleFonts.roboto(
          fontSize: fontSize ?? 14,
          fontWeight: fontWeight ?? FontWeight.w400,
          color: color ?? AppColor.BLACK,
          letterSpacing: 0.2);

  static TextStyle roboto({double? fontSize, FontWeight? fontWeight, Color? color}) =>
      GoogleFonts.roboto(
          fontSize: fontSize ?? 14,
          fontWeight: fontWeight ?? FontWeight.w400,
          color: color ?? AppColor.BLACK,
          letterSpacing: 0.2);
}
