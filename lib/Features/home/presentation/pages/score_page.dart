import 'package:islamic_quiz/core/utils/helpers/helper_methods.dart';

import '../../../../core/utils/global_imports.dart';

class ScorePage extends StatelessWidget {
  const ScorePage({
    Key? key,
    required this.answersList,
    required this.totalQuestions,
  }) : super(key: key);
  final List<bool> answersList;
  final int totalQuestions;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              50.vSizedBox,
              scoreBuild(),
              20.vSizedBox,
              scoreMessage(
                HelperMethods.calculateScore(answersList, totalQuestions),
              ),
              Spacer(),
              Appbutton(
                height: 40.h,
                borderRadius: 5,
                color: AppColors.primary,
                width: 200.w,
                textColor: AppColors.white,
                text: 'العودة الى الرئيسية',
                onPressed: () {
                  AppNavaigation.goToHome();
                },
              ),
              20.vSizedBox,
            ],
          ),
        ),
      ),
    );
  }

  Widget scoreBuild() {
    return CircleAvatar(
      backgroundColor: AppColors.secondary,

      radius: 100.r,
      child: CircleAvatar(
        backgroundColor: AppColors.primary,

        radius: 90.r,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "النتيجة",
              style: AppsStyles.s24Bold.copyWith(color: AppColors.white),
            ),
            Text(
              HelperMethods.calculateScore(
                    answersList,
                    totalQuestions,
                  ).toString() +
                  "%",
              style: AppsStyles.s28Bold.copyWith(color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget scoreMessage(int score) {
    return Text(
      score == 100
          ? "ممتاز لقد وصلت للدرجة النهائية"
          : score < 50
          ? "حاول مرة اخرى "
          : "رائع!\n  لكن تستطيع ان تسجل افضل من ذلك",
      textAlign: TextAlign.center,
      style: AppsStyles.s20Regular.copyWith(color: AppColors.primary),
    );
  }
}
