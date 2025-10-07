import 'package:aayurveda/common/utils/app_api_url.dart';
import 'package:aayurveda/data/dataSource/remote/dio/dio_client.dart';
import 'package:aayurveda/data/dataSource/remote/dio/logging_interceptor.dart';
import 'package:aayurveda/data/repository/auth_repo.dart';
import 'package:aayurveda/data/repository/single_epunch_repo.dart';
import 'package:aayurveda/provider/auth_provider.dart';
import 'package:aayurveda/provider/singlePunch_provider.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // For API AND FIREBASE
  await GetStorage.init();

  sl.registerLazySingleton(() => GetStorage());
  //? Core
  sl.registerLazySingleton(
      () => DioClient(APIConstants.BASE_URL, sl(), loggingInterceptor: sl(), storage: sl()));

  ///-------------------------------------------------------------------------------------------------------------------------------------------------
  ///--------------------------Repository-----------------------------------------------------------------------------------------------------------------------
  ///-------------------------------------------------------------------------------------------------------------------------------------------------

  //? Repository
  sl.registerLazySingleton(() => AuthRepo(dioClient: sl(), storage: sl()));
  sl.registerLazySingleton(() => SingleEPunchRepo(dioClient: sl(), storage: sl()));

  ///-------------------------------------------------------------------------------------------------------------------------------------------------
  ///----------------------Provider---------------------------------------------------------------------------------------------------------------------------
  ///-------------------------------------------------------------------------------------------------------------------------------------------------
  //? Provider
  sl.registerFactory(() => AuthProvider(authRepo: sl()));

  sl.registerLazySingleton(() => SingleEPunchProvider(singleEPunchRepo: sl()));

  ///-------------------------------------------------------------------------------------------------------------------------------------------------

  // External
  // sl.registerLazySingleton(() => GetStorage.init());
  sl.registerLazySingleton(() => LoggingInterceptor());
  sl.registerLazySingleton(() => Dio());

  ///-------------------------------------------------------------------------------------------------------------------------------------------------
}
