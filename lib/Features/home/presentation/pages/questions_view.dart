import '../../../../core/utils/global_imports.dart';
import '../../data/models/question_model.dart';
import '../widgets/question_card.dart';

class QuestionsView extends StatefulWidget {
  const QuestionsView({
    Key? key,
    required this.questions,
  }) : super(key: key);
  final List<Questions> questions;
  @override
  _QuestionsViewState createState() => _QuestionsViewState();
}

class _QuestionsViewState extends State<QuestionsView> {
  int currentQuestionIndex = 0;
  int? currentAnswerIndex;
  List<bool> answersList = [];
  bool testFinised(List<Questions> questions) {
    return answersList.length == questions.length - 1;
  }

  @override
  Widget build(BuildContext context) {
                  final answers = widget.questions[currentQuestionIndex].answers!;

    return Padding(
      padding: 20.rPadding,
      child: Column(
        children: [
          QuestionCard(
            onTap: (index) {
              setState(() {
                currentAnswerIndex = index;
              });
            },
            currentAnswerIndex: currentAnswerIndex,
            currentQuestionIndex: currentQuestionIndex,
            questions: widget.questions,
            answers: answers,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Appbutton(
                height: 40.h,
                borderRadius: 5,
                color: AppColors.primary,
                width: 100.w,
                textColor: AppColors.white,
                text: testFinised(widget.questions) ? 'انهاء' : "التالي",
                onPressed:
                    testFinised(widget.questions)
                        ? () {
                          AppNavaigation.goToPageWithParams(AppRoutes.score, {
                            'answersList': answersList,
                            'totalQuestions': widget.questions.length,
                          });
                        }
                        : () {
                          if (currentAnswerIndex == null) return;

                          answersList.add(
                            answers[answers.indexOf(
                                answers[currentAnswerIndex!],
                                )]
                                .isCorrect!,
                          );
                          setState(() {
                            currentQuestionIndex++;
                          });

                          currentAnswerIndex = null;

                          print('answersList: $answersList');
                        },
              ),
              10.hSizedBox,
              currentQuestionIndex < 1
                  ? SizedBox.shrink()
                  : Appbutton(
                    height: 40.h,
                    borderRadius: 5,
                    color: AppColors.primary,
                    width: 100.w,
                    textColor: AppColors.white,
                    text: "السابق",
                    onPressed: () {
                      setState(() {
                        currentQuestionIndex--;
                      });
                      answersList.removeLast();
                      currentAnswerIndex = null;
                    },
                  ),
            ],
          ),
        ],
      ),
    );
  }
}
