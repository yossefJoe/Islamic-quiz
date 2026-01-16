import '../../../../core/utils/global_imports.dart';
import '../../data/models/question_model.dart';

class AnswerChoice extends StatelessWidget {
const AnswerChoice({ Key? key, required this.index, this.answer, this.onTap, required this.isSelected }) : super(key: key);
final int index;
final Answers? answer;
final VoidCallback? onTap;
final bool isSelected;
  @override
  Widget build(BuildContext context){
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Card(
        color: isSelected == true ? AppColors.primary : AppColors.transparent,
        child: Padding(
          padding: 10.rPadding,
          child: Text(
            answer?.answer ?? '',
            style:
                isSelected == true
                    ? AppsStyles.s14Bold.copyWith(color: AppColors.white)
                    : AppsStyles.s14Bold.copyWith(color: AppColors.black),
          ),
        ),
      ),
    );
  }
}