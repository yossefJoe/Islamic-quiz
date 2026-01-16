import 'package:islamic_quiz/Features/home/data/models/questions_params.dart';
import 'package:islamic_quiz/Features/home/domain/repositories/home_repository.dart';

import '../../../../core/base/base_usecase.dart';
import '../../../../core/error/error_model.dart';

import 'package:dartz/dartz.dart';
import '../../data/models/question_model.dart';

class GetRandomQuestionsUsecase extends BaseUseCase<List<Questions>, int> {
  final HomeRepository repositories;

  GetRandomQuestionsUsecase(this.repositories);

  @override
  Future<Either<ErrorModel, List<Questions>>> call(int questionsCount) async {
    return await repositories.getRandomQuestions(questionsCount);
  }

  @override
  Future<Either<ErrorModel, List<Questions>>> callTest(int questionsCount) {
    throw UnimplementedError();
  }
}



