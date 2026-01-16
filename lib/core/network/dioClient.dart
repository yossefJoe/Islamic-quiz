import 'package:flutter/foundation.dart';
import 'package:islamic_quiz/core/constants/app_constants.dart';
import '../../../../core/error/api_error_handler.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


class DioClient {
  final Dio _dio;
  DioClient(this._dio) {
    BaseOptions options = BaseOptions(
      baseUrl: AppConstants.baseUrl,
      receiveDataWhenStatusError: true,
      sendTimeout: const Duration(seconds: 30),
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        // "x-api-key":
        //     "SIv5q09xLI689LNoALEh2D4Af/TsFkoypEMd/2XdtvGPfKHmU6HENZuuBgaBQKXM",
        // "appKey":
        //     "SIv5q09xLI689LNoALEh2D4Af/TsFkoypEMd/2XdtvGPfKHmU6HENZuuBgaBQKXM",
        // "Accept-Language": "en",
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    );

    _dio.options = options;

  
    
    if (kDebugMode)
      _dio.interceptors.add(
        PrettyDioLogger(),
      );
  }

  Future<Response> post({
    required String url,
    FormData? data,
    Map<String, dynamic>? queryParameters,
    bool cancelToken = false,
  }) async {

    try {
      if (cancelToken) _dio.options.headers["Authorization"] = null;
      Response response = await _dio.post(
        url,
        queryParameters: queryParameters,
        data: data,
      );
      return response;
    } on DioException catch (e) {
      throw ApiErrorHandler.getMessages(e);
    } catch (e) {
      throw ApiErrorHandler.getMessages(e);
    }
  }

  Future<Response> get({
    required String url,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.get(
      url,
      queryParameters: queryParameters,
    );
  }

  Future<Response> put({
    required String url,
    required var data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      Response response = await _dio.put(
        url,
        queryParameters: queryParameters,
        data: data,
      );
      return response;
    } on DioException catch (e) {
      throw ApiErrorHandler.getMessages(e);
    } catch (e) {
      throw ApiErrorHandler.getMessages(e);
    }
  }

  Future<Response> delete({
    required String url,
    required var data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      Response response = await _dio.delete(
        url,
        queryParameters: queryParameters,
        data: data,
      );

      return response;
    } on DioException catch (e) {
      throw ApiErrorHandler.getMessages(e);
    } catch (e) {
      throw ApiErrorHandler.getMessages(e);
    }
  }

  // void updateHeaders() {
  //   String lang =
  //       _appPrefs.get(AppPrefsKeys.locale, defaultValue: "ar") ?? "ar";

  //   _dio.options.headers["Accept-Language"] = lang;
  // }
}
