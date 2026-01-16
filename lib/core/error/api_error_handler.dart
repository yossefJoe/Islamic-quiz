import 'dart:developer';
import '../../../../core/error/error_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiErrorHandler {
  static ReadableFailure getMessages(error) {
    if (error is DioException &&
        error.response != null &&
        error.response!.data != null) {
      log("${error.response.toString()}}", name: 'ReadableFailure');
      try {
        if (error.response!.data['message'] != null) {
          return ReadableFailure(message: error.response!.data['message']);
        }
        return ReadableFailure(
          message:
              "${error.response!.statusCode} ${error.response!.statusMessage}",
        );
      } on FormatException catch (e) {
        log(
          "format exception: ${e.toString()}",
          name: "catch readable failure",
        );
      } catch (e) {
        log("catch exception: ${e.toString()}", name: "catch readable failure");
      }
    }

    if (error is Exception) {
      try {
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              break;
            case DioExceptionType.connectionTimeout:
              return ReadableFailure(message: "مشكلة في الاتصال");
            case DioExceptionType.receiveTimeout:
              return ReadableFailure(message: "مشكلة في الاتصال");
            case DioExceptionType.sendTimeout:
              return ReadableFailure(message: "انتهت مهلة الاتصال");
            case DioExceptionType.unknown:
              return ReadableFailure(message: "لا يمكن الإتصال");
            case DioExceptionType.badResponse:
              switch (error.response!.statusCode) {
                case 400:
                  return ReadableFailure(message: "خطأ في الطلب");
                case 401:
                  return ReadableFailure(message: "غير مصرح به الطلب");
                case 404:
                  return ReadableFailure(message: "لم يتم العثور على الطلب");
                case 500:
                  return ReadableFailure(message: "مشكلة في السيرفر");
                case 503:
                  return ReadableFailure(message: "الخدمة غير متوفرة");
                default:
              }
              break;
            case DioExceptionType.badCertificate:
              return ReadableFailure(message: "شهادة غير صالحة");
            case DioExceptionType.connectionError:
              return ReadableFailure(message: "مشكلة في الاتصال");
          }
        } else {
          log(
            "error is not dio error ${error.toString()}",
            name: "apiErrorHandler:6 getMessages",
          );
        }
      } on FormatException catch (e) {
        log(
          "format exception: ${e.message}",
          name: "apiErrorHandler:7 getMessages",
        );
      } catch (e) {
        log(
          "catch exception: ${e.toString()}",
          name: "apiErrorHandler:8 getMessages",
        );
      }
    } else {}
    return ReadableFailure(message: "حدث خطأ غير متوقع");
  }
}
