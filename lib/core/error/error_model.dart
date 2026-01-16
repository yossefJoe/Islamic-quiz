import 'package:equatable/equatable.dart';

abstract class ErrorModel extends Equatable {
  const ErrorModel();

  String get message;

  @override
  List<Object?> get props => [message];
}

class JsonFailure extends ErrorModel {
  @override
  final String message;

  const JsonFailure({
    required this.message,
  });
}

class ReadableFailure extends ErrorModel {
  @override
  final String message;
  final dynamic data;

  const ReadableFailure({
    required this.message,
    this.data,
  });
}

class ErrorElement {
  ErrorElement({
    required this.body,
  });

  final String body;

  factory ErrorElement.fromJson(Map<String, dynamic> json) => ErrorElement(
        body: json["body"] ?? 'N/A Body',
      );

  Map<String, dynamic> toJson() => {
        "body": body,
      };
}

String getErrorsAsString(ErrorModel? error) {
  String errorMesage = '';
  if (error == null) return "حدث خطأ غير متوقع";
  if (error is JsonFailure) errorMesage = error.message;
  if (error is ReadableFailure) errorMesage = error.message;
  return errorMesage;
}
