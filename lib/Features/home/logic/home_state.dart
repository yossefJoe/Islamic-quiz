part of 'home_cubit.dart';

class HomeState extends Equatable {
  final BaseState state;
  final BaseState categoryState;
  final BaseState questionsState;
  final BaseState randomQuestionsState;
  final List<Questions>? questions;
  final List<Questions>? randomQuestions;
  final List<CategoryModel>? categories;
  final ErrorModel? error;
  final ErrorModel? categoryError;
  final ErrorModel? questionsError;
  final ErrorModel? randomQuestionsError;

  const HomeState({
    this.state = BaseState.initial,
    this.error,
    this.categoryState = BaseState.initial,
    this.categories,
    this.categoryError,
    this.questions,
    this.questionsState = BaseState.initial,
    this.questionsError,
    this.randomQuestions,
    this.randomQuestionsState = BaseState.initial,
    this.randomQuestionsError,
  });

  HomeState copyWith({
    BaseState? state,
    ErrorModel? error,
    BaseState? categoryState,
    List<CategoryModel>? categories,
    ErrorModel? categoryError,
    List<Questions>? questions,
    BaseState? questionsState,
    ErrorModel? questionsError,
    List<Questions>? randomQuestions,
    BaseState? randomQuestionsState,
    ErrorModel? randomQuestionsError,
  }) {
    return HomeState(
      state: state ?? this.state,
      error: error ?? this.error,
      categoryState: categoryState ?? this.categoryState,
      categories: categories ?? this.categories,
      categoryError: categoryError ?? this.categoryError,
      questions: questions ?? this.questions,
      questionsState: questionsState ?? this.questionsState,
      questionsError: questionsError ?? this.questionsError,
      randomQuestions: randomQuestions ?? this.randomQuestions,
      randomQuestionsState: randomQuestionsState ?? this.randomQuestionsState,
      randomQuestionsError: randomQuestionsError ?? this.randomQuestionsError,
    );
  }

  @override
  List<Object?> get props => [
    state,
    error,
    categoryState,
    categories,
    categoryError,
    questions,
    questionsState,
    questionsError,
    randomQuestions,
    randomQuestionsState,
    randomQuestionsError,
  ];
}
