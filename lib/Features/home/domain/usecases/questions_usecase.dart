import 'package:islamic_quiz/Features/home/data/models/questions_params.dart';
import 'package:islamic_quiz/Features/home/domain/repositories/home_repository.dart';

import '../../../../core/base/base_usecase.dart';
import '../../../../core/error/error_model.dart';

import 'package:dartz/dartz.dart';
import '../../data/models/question_model.dart';

class QuestionsUsecase extends BaseUseCase<List<Questions>, QuestionsParams> {
  final HomeRepository repositories;

  QuestionsUsecase(this.repositories);

  @override
  Future<Either<ErrorModel, List<Questions>>> call(QuestionsParams parameters) async {
    return await repositories.getQuestions(parameters);
  }

  @override
  Future<Either<ErrorModel, List<Questions>>> callTest(QuestionsParams parameters) {
    throw UnimplementedError();
  }
}



