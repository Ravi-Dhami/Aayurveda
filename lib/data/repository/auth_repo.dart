import 'dart:async';

import 'package:aayurveda/common/utils/app_api_url.dart';
import 'package:aayurveda/common/utils/app_prefrence.dart';
import 'package:aayurveda/data/dataSource/remote/dio/dio_client.dart';
import 'package:aayurveda/data/dataSource/remote/exception/api_error_handler.dart';
import 'package:aayurveda/data/dataSource/repository/api_response.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';


class AuthRepo {
  final DioClient dioClient;
  final GetStorage storage;

  AuthRepo({
    required this.dioClient,
    required this.storage,
  });

  Future<ApiResponse> login(clientCode, empCode) async {
    try {
      Response response = await dioClient.post(
        "Authentication/GetLoginWithEmpCode?ClientCode=$clientCode&EmpCode=$empCode",
        // APIConstants.LOGIN + clientCode,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  Future<ApiResponse> validateLogin(data) async {
    try {
      Response response = await dioClient.post(APIConstants.VALIDATE_LOGIN, data: data);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }


  Future<void> setUserToken(token) async {
    return await storage.write(AppLocal.TOKEN, token);
  }

  Future<void> setValue(key, value) async {
    return await storage.write(key, value);
  }


  Future<bool> clearSharedData() async {
    await storage.erase();
    return true;
  }

  dynamic getValue(key) {
    return storage.read(key) ?? "";
  }
}
