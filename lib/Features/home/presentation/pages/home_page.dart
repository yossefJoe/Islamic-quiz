import '../../../../core/utils/global_imports.dart';
import '../../logic/home_cubit.dart';
import '../widgets/categories_view.dart';
import '../widgets/random_quiz.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    final homeCubit = sl<HomeCubit>();
    if (homeCubit.state.categories?.isEmpty ?? true) {
      homeCubit.getCategories();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: 20.rPadding,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RandomQuiz(),
                20.vSizedBox,
                Text('أختر الفئة', style: AppsStyles.s20Bold),
                CategoriesView(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
