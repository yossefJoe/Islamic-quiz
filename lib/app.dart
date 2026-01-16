import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:islamic_quiz/blocs.dart';
import 'core/resources/routes_manager.dart';
import 'core/theme/theme_controller.dart';
import 'core/utils/global_imports.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   ConnectivityService.instance.startMonitoring();
    // });

    // 2. Register it with Localingo

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: BlocManager(
        child: MaterialApp.router(
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: RoutesManager.router,
          debugShowCheckedModeBanner: false,
          title: 'Islamic Quiz',
          theme: AppTheme.lightTheme,
          builder: EasyLoading.init(),
        ),
      ),
    );
  }
}
