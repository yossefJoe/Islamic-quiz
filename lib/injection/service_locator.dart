import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:islamic_quiz/core/base/base_network_call.dart';
import '../Features/home/data/repositories/home_repositories_imp.dart';
import '../Features/home/domain/repositories/home_repository.dart';
import '../Features/home/domain/usecases/categories_usecase.dart';
import '../Features/home/domain/usecases/questions_usecase.dart';
import '../Features/home/domain/usecases/random_questions_usecase.dart';
import '../Features/home/logic/home_cubit.dart';
import '../core/network/dioClient.dart';
import '../core/network/network_info.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Network
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // Dio Client
  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerLazySingleton<DioClient>(() => DioClient(sl<Dio>()));
  sl.registerLazySingleton<NetworkClient>(() => NetworkClient());

  // to use dio :
  // final dio = sl<DioClient>().dio;

  // Navigation
  sl.registerLazySingleton<GlobalKey<NavigatorState>>(
    () => GlobalKey<NavigatorState>(),
  );
  // Storage
  sl.registerLazySingleton<GetStorage>(() => GetStorage());
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  // Home
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImp(sl<NetworkClient>()),
  );
  sl.registerLazySingleton<GetCategoriesUsecase>(
    () => GetCategoriesUsecase(sl<HomeRepository>()),
  );
  sl.registerLazySingleton<GetRandomQuestionsUsecase>(
    () => GetRandomQuestionsUsecase(sl<HomeRepository>()),
  );
  sl.registerLazySingleton<QuestionsUsecase>(
    () => QuestionsUsecase(sl<HomeRepository>()),
  );
  sl.registerLazySingleton<HomeCubit>(
    () => HomeCubit(sl<GetCategoriesUsecase>(), sl<QuestionsUsecase>(), sl<GetRandomQuestionsUsecase>()),
  );

  // to use these:
  //   final languageCode = sl<LocalizationService>().languageCode;
  //   final strings = sl<LocalizationService>().strings;

  // -------------------------------
  // ✳️ Example: Register APIs & Repos
  // بعد كده لما تبني الـ features
  // تقدر تسجلها كده:
  //
  // sl.registerLazySingleton<AuthApi>(
  //   () => AuthApi(sl<DioClient>().dio),
  // );
  //
  // sl.registerLazySingleton<AuthRepo>(
  //   () => AuthRepoImpl(sl<AuthApi>()),
  // );
  //
  // sl.registerFactory(() => LoginCubit(sl<AuthRepo>()));
  // -------------------------------
}
