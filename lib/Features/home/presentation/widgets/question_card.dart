import '../../../../core/utils/global_imports.dart';
import '../../data/models/question_model.dart';
import 'answer_choice.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    Key? key,
    required this.currentQuestionIndex,
    required this.currentAnswerIndex,
    required this.questions,
    required this.answers,
    required this.onTap,
  }) : super(key: key);
  final int currentQuestionIndex;
  final int? currentAnswerIndex;
  final List<Questions> questions;
  final List<Answers> answers;
  final void Function(int index)? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: AppColors.shadow,
      elevation: 10,
      child: Padding(
        padding: 10.rPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "السؤال" + "${currentQuestionIndex + 1} من ${questions.length}",
              style: AppsStyles.s14Bold.copyWith(color: AppColors.black),
            ),
            Text(questions[currentQuestionIndex].q ?? ''),
            ListView.builder(
              shrinkWrap: true,
              itemCount: answers.length,
              itemBuilder: (context, index) {
                final answer = answers[index];
                return AnswerChoice(
                  isSelected: currentAnswerIndex == index,
                  index: index,
                  answer: answer,
                  onTap: () {
                    onTap?.call(index);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
