import 'dart:ui';

import 'package:aayurveda/common/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class ThemeLoader extends StatelessWidget {
  const ThemeLoader({super.key});
  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: Container(
        color: Colors.white.withOpacity(.05),
        child: const Center(
          child: SpinKitFadingCircle(
            color: AppColor.BLACK,
          ),
        ),
      ),
    );
  }
}
