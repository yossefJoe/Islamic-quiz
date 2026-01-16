import 'package:islamic_quiz/Features/home/data/models/question_model.dart';
import 'package:islamic_quiz/Features/home/data/models/questions_params.dart';

import '../../../core/base/base_states.dart';
import '../../../core/base/base_usecase.dart';
import '../../../core/error/error_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/category_model.dart';
import '../domain/usecases/categories_usecase.dart';
import '../domain/usecases/questions_usecase.dart';
import '../domain/usecases/random_questions_usecase.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetCategoriesUsecase getCategoriesUsecase;
  final QuestionsUsecase getQuestionsUsecase;
  final GetRandomQuestionsUsecase getRandomQuestionsUsecase;
  

  HomeCubit(this.getCategoriesUsecase, this.getQuestionsUsecase, this.getRandomQuestionsUsecase) : super(const HomeState());

  Future<void> getCategories() async {
    emit(state.copyWith(categoryState: BaseState.loading));
    final res = await getCategoriesUsecase(const NoParameters());
    res.fold(
      (e) => emit(
        state.copyWith(categoryState: BaseState.error, categoryError: e),
      ),
      (list) => emit(
        state.copyWith(categoryState: BaseState.loaded, categories: list),
      ),
    );
  }
  Future<void> getQuestions(QuestionsParams params) async {
    emit(state.copyWith(questionsState: BaseState.loading));
    final res = await getQuestionsUsecase(params);
    res.fold(
      (e) => emit(
        state.copyWith(questionsState: BaseState.error, questionsError: e),
      ),
      (list) => emit(
        state.copyWith(questionsState: BaseState.loaded, questions: list),
      ),
    );
  }
  Future<void> getRandomQuestions(int questionsCount) async {
    emit(state.copyWith(randomQuestionsState: BaseState.loading));
    final res = await getRandomQuestionsUsecase(questionsCount);
    res.fold(
      (e) => emit(
        state.copyWith(randomQuestionsState: BaseState.error, randomQuestionsError: e),
      ),
      (list) => emit(
        state.copyWith(randomQuestionsState: BaseState.loaded, randomQuestions: list),
      ),
    );
  }
}
