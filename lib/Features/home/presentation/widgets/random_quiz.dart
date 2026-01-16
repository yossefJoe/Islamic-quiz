import 'package:islamic_quiz/Features/home/presentation/widgets/questions_count_sheet.dart';

import '../../../../core/utils/global_imports.dart';

class RandomQuiz extends StatelessWidget {
  const RandomQuiz({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: 20.rPadding,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أختبر معلوماتك الدينية والإسلامية',
                  style: AppsStyles.s14Bold.copyWith(color: AppColors.white),
                ),
                20.vSizedBox,
                Appbutton(
                  height: 40.h,
                  borderRadius: 5,
                  textColor: AppColors.primary,
                  width: 100.w,
                  color: AppColors.white,
                  text: 'أبدا اختبار عشوائي',
                  onPressed: () {
                    showQuestionsCountSheet(context, null);
                  },
                ),
              ],
            ),
            Icon(FontAwesomeIcons.trophy, size: 50.r, color: AppColors.white),
          ],
        ),
      ),
    );
  }
}
