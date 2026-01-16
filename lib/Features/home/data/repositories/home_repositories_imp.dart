import 'package:islamic_quiz/Features/home/data/models/category_model.dart';
import 'package:islamic_quiz/Features/home/data/models/question_model.dart';
import '../../../../core/api/end_points.dart';
import '../../../../core/base/base_network_call.dart';
import '../../../../core/base/base_response.dart';
import '../../../../core/error/error_model.dart';
import 'package:dartz/dartz.dart';
import '../../domain/repositories/home_repository.dart';
import '../models/questions_params.dart';

class HomeRepositoryImp implements HomeRepository {
  final NetworkClient networkClient;
  HomeRepositoryImp(this.networkClient);

  @override
  Future<Either<ErrorModel, List<CategoryModel>>> getCategories() async {
    final result = await networkClient(
      url: EndPoints.categories,
      data: const {},
      type: NetworkCallType.get,
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final data = r.data;

        if (data is Map<String, dynamic>) {
          final base = BaseResponse.fromJson(data);
          if (!(base.success ?? false)) {
            return Left(ReadableFailure(message: base.message));
          }

          final raw = base.data;
          if (raw is List) {
            final list =
                raw
                    .whereType<Map<String, dynamic>>()
                    .map(CategoryModel.fromJson)
                    .toList();
            return Right(list);
          }
          return const Left(JsonFailure(message: 'Unexpected data shape'));
        }

        if (data is List) {
          // API رجع List مباشرة
          final list =
              data
                  .whereType<Map<String, dynamic>>()
                  .map(CategoryModel.fromJson)
                  .toList();
          return Right(list);
        }

        return const Left(JsonFailure(message: 'Unexpected data shape'));
      } catch (e) {
        return Left(JsonFailure(message: e.toString()));
      }
    });
  }

  @override
  Future<Either<ErrorModel, List<Questions>>> getQuestions(
    QuestionsParams parameters,
  ) async {
    try {
      final result = await networkClient(
        url:
            "${EndPoints.categories}/${parameters.categoryId}/questions?page=${parameters.randomNumber}&limit=${parameters.questionsCount}",
        data: const {},
        type: NetworkCallType.get,
      );

      return result.fold((l) => Left(l), (r) {
        try {
          final data = r.data;

          print('📦 Raw response: $data');

          if (data is Map<String, dynamic>) {
            // ✅ استخدم الـ response مباشرة
            if (data.containsKey('questions')) {
              final questionsData = data['questions'];

              print('📝 Questions data type: ${questionsData.runtimeType}');
              print(
                '📝 Questions count: ${questionsData is List ? questionsData.length : 0}',
              );

              if (questionsData is List) {
                final list =
                    questionsData.whereType<Map<String, dynamic>>().map((json) {
                      try {
                        return Questions.fromJson(json);
                      } catch (e) {
                        print('❌ Error parsing question: $e');
                        print('📄 Question data: $json');
                        rethrow;
                      }
                    }).toList();

                print('✅ Parsed ${list.length} questions successfully');
                return Right(list);
              } else {
                return const Left(
                  JsonFailure(message: 'questions is not a List'),
                );
              }
            }

            return const Left(
              JsonFailure(message: 'questions key not found in response'),
            );
          }

          return const Left(JsonFailure(message: 'Response is not a Map'));
        } catch (e, stackTrace) {
          print('❌ Parsing error: $e');
          print('📚 Stack trace: $stackTrace');
          return Left(JsonFailure(message: e.toString()));
        }
      });
    } catch (e) {
      print('❌ Network error: $e');
      return Left(JsonFailure(message: 'Network error: ${e.toString()}'));
    }
  }
  
  @override
  Future<Either<ErrorModel, List<Questions>>> getRandomQuestions(int questionsCount)async {
    final result = await networkClient(
      url: "${EndPoints.randomQuestions}?count=${questionsCount}",
      data: const {},
      type: NetworkCallType.get,
    );

    return result.fold((l) => Left(l), (r) {
      try {
        final data = r.data;

        if (data is Map<String, dynamic>) {
          final base = BaseResponse.fromJson(data);
          if (!(base.success ?? false)) {
            return Left(ReadableFailure(message: base.message));
          }

          final raw = base.data;
          if (raw is List) {
            final list =
                raw
                    .whereType<Map<String, dynamic>>()
                    .map(Questions.fromJson)
                    .toList();
            return Right(list);
          }
          return const Left(JsonFailure(message: 'Unexpected data shape'));
        }

        if (data is List) {
          // API رجع List مباشرة
          final list =
              data
                  .whereType<Map<String, dynamic>>()
                  .map(Questions.fromJson)
                  .toList();
          return Right(list);
        }

        return const Left(JsonFailure(message: 'Unexpected data shape'));
      } catch (e) {
        return Left(JsonFailure(message: e.toString()));
      }
    });
  }
}
