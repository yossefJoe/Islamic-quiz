import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'app.dart';
import 'core/utils/bloc_observer.dart';
import 'core/utils/helpers/easy_loading_helper.dart';
import 'injection/service_locator.dart';

void main() async {
  await GetStorage.init();
  init();
  Bloc.observer = SimpleBlocObserver();

  // String? token = await TokenService.getUserToken();
  // print("token: $token");
  WidgetsFlutterBinding.ensureInitialized();
  EasyLoadingHelper.config();
  runApp(const MyApp());
}
