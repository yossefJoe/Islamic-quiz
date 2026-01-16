import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_quiz/Features/home/logic/home_cubit.dart';
import 'core/utils/global_imports.dart';

class BlocManager extends StatelessWidget {
  const BlocManager({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider<HomeCubit>(create: (context) => sl<HomeCubit>()),
    ], child: child);
  }
}
