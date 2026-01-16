import 'package:islamic_quiz/Features/home/data/models/category_model.dart';

import '../../../../core/utils/global_imports.dart';
import 'questions_count_sheet.dart';

class TestCategory extends StatelessWidget {
  const TestCategory({Key? key, required this.category}) : super(key: key);
  final CategoryModel category;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: 10.rPadding,
        child: Row(
          children: [
            Text(category.arabicName ?? ''),
            Spacer(),
            Appbutton(
              height: 40.h,
              borderRadius: 5,
              color: AppColors.primary,
              width: 100.w,
              textColor: AppColors.white,
              text: "ابدأ الأختبار",
              onPressed: () {
                showQuestionsCountSheet(context, category);
              },
            ),
          ],
        ),
      ),
    );
  }
}
