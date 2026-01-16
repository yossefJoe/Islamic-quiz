import 'package:islamic_quiz/Features/home/domain/repositories/home_repository.dart';

import '../../../../core/base/base_usecase.dart';
import '../../../../core/error/error_model.dart';

import 'package:dartz/dartz.dart';

import '../../data/models/category_model.dart';

class GetCategoriesUsecase extends BaseUseCase<List<CategoryModel>, NoParameters> {
  final HomeRepository repositories;

  GetCategoriesUsecase(this.repositories);

  @override
  Future<Either<ErrorModel, List<CategoryModel>>> call(NoParameters parameters) async {
    return await repositories.getCategories();
  }

  @override
  Future<Either<ErrorModel, List<CategoryModel>>> callTest(NoParameters parameters) {
    throw UnimplementedError();
  }
}



