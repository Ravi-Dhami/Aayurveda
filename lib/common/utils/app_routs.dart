import 'package:aayurveda/main.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
class AppRoute {
  static const String HOME = "/";
  static const String LOGIN = "/login";
  static const String FORGOT = "/forgot";
}

///Create Screen Export file
class Routes {
  static Route<dynamic> generatedRoutes(RouteSettings settings) {
    switch (settings.name) {
      ///----------------------------------------Login---------------------------------------------------------///
      case AppRoute.LOGIN:
        return PageTransition(
          child: const MyHomePage(),
          type: PageTransitionType.fade,
        );
      // MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoute.FORGOT:
        return PageTransition(
          child: const MyHomePage(),
          type: PageTransitionType.fade,
        );

      ///-----------------------------------------------------------------------------------------------------------///
      default:
        return PageTransition(
          child: const MyHomePage(),
          type: PageTransitionType.fade,
        );
    }
  }
}
