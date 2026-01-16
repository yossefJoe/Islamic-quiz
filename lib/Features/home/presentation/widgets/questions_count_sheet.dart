import '../../../../core/utils/global_imports.dart';
import '../../data/models/category_model.dart';

void showQuestionsCountSheet(
  BuildContext context,
  CategoryModel? category,
) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      return QuestionsCountSheet(category: category);
    },
  );
}

class QuestionsCountSheet extends StatefulWidget {
  const QuestionsCountSheet({
    Key? key,
    required this.category,
  }) : super(key: key);
  final CategoryModel? category;
  @override
  State<QuestionsCountSheet> createState() => _QuestionsCountSheetState();
}

class _QuestionsCountSheetState extends State<QuestionsCountSheet> {
  bool isSelected = false;
  int? questionsCount;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 20.rPadding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('أختر عدد الأسئلة', style: AppsStyles.s20Bold),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [countChoise(10), countChoise(20), countChoise(30)],
          ),
          20.vSizedBox,
          Appbutton(
            height: 40.h,
            borderRadius: 20,
            width: 100.w,
            // color: AppColors.primary,
            text: "تأكيد",
            onPressed: () {
              Navigator.pop(context);
              if (widget.category != null) {
                AppNavaigation.pushToPageWithParams(AppRoutes.questions, {
                  "category": widget.category,
                  "questionsCount": questionsCount,
                });
              } else {
                AppNavaigation.pushToPageWithParams(AppRoutes.questions, {
                  "questionsCount": questionsCount,
                });
                // random
              }
            },
          ),
        ],
      ),
    );
  }

  Widget countChoise(int count) {
    bool isSelected = questionsCount == count;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,

      onTap: () {
        setState(() {
          questionsCount = count;
        });
        print(questionsCount);
      },
      child: Container(
        width: 80.w,
        padding: 10.rPadding,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: !isSelected ? AppColors.primary : AppColors.grey,
          ),
        ),
        child: Center(
          child: Text(
            count.toString(),
            style: AppsStyles.s20Bold.copyWith(
              color: isSelected ? AppColors.white : AppColors.black,
            ),
          ),
        ),
      ),
    );
  }
}
