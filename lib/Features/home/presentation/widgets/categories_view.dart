import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/base/base_states.dart';
import '../../../../core/utils/global_imports.dart';
import '../../logic/home_cubit.dart';
import 'test_category.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.categoryState == BaseState.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.categoryState == BaseState.error) {
          return Text(state.categoryError!.message);
        }
        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: state.categories!.length,
          itemBuilder: (context, index) {
            return TestCategory(category: state.categories![index]);
          },
        );
      },
    );
  }
}
