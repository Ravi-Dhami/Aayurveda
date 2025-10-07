import 'package:aayurveda/common/utils/app_api_url.dart';
import 'package:aayurveda/data/dataSource/remote/dio/dio_client.dart';
import 'package:aayurveda/data/dataSource/remote/exception/api_error_handler.dart';
import 'package:aayurveda/data/dataSource/repository/api_response.dart';
import 'package:aayurveda/services/dio/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';


class SingleEPunchRepo {
  final DioClient dioClient;
  final GetStorage storage;

  SingleEPunchRepo({
    required this.dioClient,
    required this.storage,
  });

  Future<ApiResponse> ePunchIndicator(data) async {
    try {
      Response response =
          await dioClient.post(APIConstants.LOGIN, data: data);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }


  Future<ApiResponse> ePunchLocationGet(queryParameters) async {
    try {
      Response response = await dioClient.get(APIConstants.LOGIN,
          queryParameters: queryParameters,
          options: Options(headers: {
            "Accept": "application/json",
            "Authorization": "Bearer 629b5c3c-3047-4ebe-bc77-4c4532520e32",
          }));
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  Future<ApiResponse> getLocationToken(queryParameters) async {
    try {
      Response response = await DioApi()
          .post(APIConstants.LOGIN, queryParameters: queryParameters);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  Future<ApiResponse> getLocationList(queryParameters, options) async {
    try {
      Response response = await DioApi().get(APIConstants.LOGIN,
          queryParameters: queryParameters, options: options);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }


  dynamic getValue(key) {
    return storage.read(key) ?? "";
  }

  dynamic setValue(key, value) {
    return storage.write(key, value);
  }
}
