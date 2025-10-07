// ignore_for_file: unnecessary_brace_in_string_interps, avoid_print

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:aayurveda/common/utils/app_prefrence.dart';
import 'package:aayurveda/data/dataSource/remote/dio/logging_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';



class DioClient {
  final String baseUrl;
  final LoggingInterceptor loggingInterceptor;
  final GetStorage storage;

  late Dio dio;
  late String token;
  late int id;

  DioClient(
      this.baseUrl,
      Dio dioC, {
        required this.loggingInterceptor,
        required this.storage,
      }) {
    token = storage.read(AppLocal.TOKEN) ?? "";
    log("Authorization -> $token");
    dio = dioC;
    dio
      ..options.baseUrl = baseUrl
      ..options.connectTimeout = const Duration(milliseconds: 60000)
      ..options.receiveTimeout = const Duration(milliseconds: 60000)
      ..httpClientAdapter
      ..options.headers = {
        //? update based on data parsing method
        // 'Content-Type': 'application/json; charset=UTF-8',
        //? Authorization
        'Authorization': 'Bearer $token'
      };
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        //? Handle Authorization token auto
        token = storage.read(AppLocal.TOKEN) ?? "";
        options.headers['Authorization'] = "Bearer $token";
        log("Authorization --> $token");
        handler.next(options);
      },
    ));
    dio.interceptors.add(loggingInterceptor);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Update latest Token in every request
          token = storage.read(AppLocal.TOKEN) ?? "";
          handler.next(options);
        },
        onError: (e, handler) async {
          log("error --> ${e}");
          log("error data --> ${e.response?.data["error"]}");
          handler.reject(e);
          // Update Token Base on Refresh Token
          // if (e.response?.statusCode == 401 &&
          //     e.response?.data["message"].toString() ==
          //         "Authentication failed (token).") {
          //   token = sharedPreferences.getString(AppConstants.TOKEN) ?? "";
          //   log("interceptor TOKEN --> $token");
          //   try {
          //     RequestOptions requestOptions = e.requestOptions;
          //     requestOptions.headers["Authorization"] = 'Bearer $token';
          //     Response newResponse = await _retry(requestOptions);
          //     if (newResponse.statusCode == 200) {
          //       handler.resolve(newResponse);
          //     }
          //     handler.reject(e.error);
          //     return;
          //   } catch (err, st) {
          //     log(err);
          //     handler.reject(e);
          //     return;
          //   }
          // }
        },
      ),
    );
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    try {
      final options = Options(
        method: requestOptions.method,
        headers: requestOptions.headers,
      );
      var response = dio.request<dynamic>(
        requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        options: options,
      );
      return response;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      log('===============${e.toString()}');
      rethrow;
    }
  }

  Future<Response> get(
      String uri, {
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onReceiveProgress,
      }) async {
    try {
      var response = await dio.get(
        uri,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      log('===============${e.toString()}');
      rethrow;
    }
  }

  Future<Response> post(
      String uri, {
        data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
      }) async {
    try {
      var response = await dio.post(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      String str = json.encode(response.data).trim().replaceAll('\\r\\n', "");
      var d = jsonDecode(str.trim());
      Response r = Response(
        requestOptions: response.requestOptions,
        data: d,
        extra: response.extra,
        headers: response.headers,
        isRedirect: response.isRedirect,
        redirects: response.redirects,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
      );
      return r;
    } on FormatException catch (_) {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> put(
      String uri, {
        data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
      }) async {
    try {
      var response = await dio.put(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on FormatException catch (_) {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> delete(
      String uri, {
        data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
      }) async {
    try {
      var response = await dio.delete(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on FormatException catch (_) {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }
}
