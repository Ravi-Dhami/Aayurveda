import 'dart:async';
import 'package:aayurveda/common/utils/app_routs.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class NoInternetService {
  late StreamSubscription subscription;

  getConnectivity() => subscription = Connectivity().onConnectivityChanged.listen(
        (List<ConnectivityResult> result) async {
          if (result.contains(ConnectivityResult.mobile)) {
            debugPrint("Mobile Data");
          } else if (result.contains(ConnectivityResult.wifi)) {
            debugPrint("Wifi Data");
          } else if (result.contains(ConnectivityResult.none)) {
            navigatorKey.currentState
                ?.pushNamed(AppRoute.LOGIN); // navigate to login, with null-aware check
            debugPrint("No Internet");
          }
        },
      );
}

///No Internet Connection on tap function like this
// onTap: () async {
// List<ConnectivityResult> result = await Connectivity().checkConnectivity();
// if (result.contains(ConnectivityResult.none)) {
// ScaffoldMessenger.of(context).showSnackBar(
// const SnackBar(content: Text('You\'re not connected to a network')));
// } else if (result.contains(ConnectivityResult.wifi) || result.contains(ConnectivityResult.mobile)) {
// if(authProvider.authRepo.getValue(AppLocal.autoLogin)==1){
// Navigator.pushNamedAndRemoveUntil(
// context, AppRoute.dashBoard, (route) => false);
// }else{
// Navigator.of(context).popUntil((route) => route.isFirst);
// }
//
// }
// },
