import 'package:islamic_quiz/Features/home/data/models/question_model.dart';
import 'package:islamic_quiz/Features/home/data/models/questions_params.dart';
import '../../../../core/error/error_model.dart';

import 'package:dartz/dartz.dart';

import '../../data/models/category_model.dart';


abstract class HomeRepository {
  Future<Either<ErrorModel, List<CategoryModel>>> getCategories();
  Future<Either<ErrorModel, List<Questions>>> getQuestions(QuestionsParams parameters);
  Future<Either<ErrorModel, List<Questions>>> getRandomQuestions(int questionsCount);


}
