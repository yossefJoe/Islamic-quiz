import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:islamic_quiz/Features/home/data/models/category_model.dart';
import 'package:islamic_quiz/Features/home/presentation/pages/questions_page.dart';
import '../../Features/home/presentation/pages/home_page.dart';
import '../../Features/home/presentation/pages/score_page.dart';
import '../../injection/service_locator.dart';
import '../constants/app_routes.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

class RoutesManager {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.inital,
    observers: [routeObserver],
    navigatorKey: sl<GlobalKey<NavigatorState>>(),
    routes: [
      GoRoute(
        path: AppRoutes.inital,
        builder: (context, state) => HomePage(),
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => HomePage(),
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.score,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final answersList = data["answersList"] as List<bool>;
          final totalQuestions = data["totalQuestions"] as int;
          return ScorePage(
            answersList: answersList,
            totalQuestions: totalQuestions,
          );
        },
        // HelperMethods.initalScreen(),
      ),

      GoRoute(
        path: AppRoutes.questions,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          CategoryModel? category = data["category"] as CategoryModel?;
          final questionsCount = data["questionsCount"] as int;
          return QuestionsPage(
            category: category,
            questionsCount: questionsCount,
          );
        },
      ),
    ],
  );
}
