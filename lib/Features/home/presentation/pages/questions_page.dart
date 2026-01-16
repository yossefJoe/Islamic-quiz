import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_quiz/Features/home/data/models/category_model.dart';
import 'package:islamic_quiz/Features/home/data/models/question_model.dart';
import 'package:islamic_quiz/Features/home/presentation/pages/questions_view.dart';
import 'package:islamic_quiz/Features/home/presentation/widgets/answer_choice.dart';
import 'package:islamic_quiz/Features/home/presentation/widgets/question_card.dart';

import '../../../../core/base/base_states.dart';
import '../../../../core/utils/global_imports.dart';
import '../../../../core/utils/helpers/helper_methods.dart';
import '../../data/models/questions_params.dart';
import '../../logic/home_cubit.dart';

class QuestionsPage extends StatefulWidget {
  const QuestionsPage({
    Key? key,
    required this.category,
    required this.questionsCount,
  }) : super(key: key);
  final CategoryModel? category;
  final int questionsCount;

  @override
  _QuestionsPageState createState() => _QuestionsPageState();
}

class _QuestionsPageState extends State<QuestionsPage> {
  @override
  void initState() {
    getQuestions();
    super.initState();
  }

  void getQuestions() {
    final homeCubit = sl<HomeCubit>();
    if (widget.category != null) {
      homeCubit.getQuestions(
        QuestionsParams(
          categoryId: widget.category!.id,
          questionsCount: widget.questionsCount,
          randomNumber: HelperMethods.pageRandomNumber(widget.questionsCount),
        ),
      );
    } else {
      homeCubit.getRandomQuestions(widget.questionsCount);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category?.arabicName ?? '')),
      body: SafeArea(
        child:
            widget.category == null
                ? BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state.randomQuestionsState == BaseState.loaded) {
                      final questions = state.randomQuestions!;
                      return QuestionsView(questions: questions);
                    }
                    if (state.randomQuestionsState == BaseState.error) {
                      return Text(state.randomQuestionsError!.message);
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                )
                : BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state.questionsState == BaseState.loaded) {
                      final questions = state.questions!;
                      return QuestionsView(questions: questions);
                    }
                    if (state.questionsState == BaseState.error) {
                      return Text(state.questionsError!.message);
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
      ),
    );
  }
}
