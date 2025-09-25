import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_app/core/injection/providers.dart';
import 'package:sign_app/core/utils/logger.dart';
import 'package:sign_app/presentation/pages/sign_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppLogger.divider();
  AppLogger.info('Sign Display App Starting...', tag: 'MAIN');
  AppLogger.divider();

  AppLogger.debug('Setting preferred orientations', tag: 'MAIN');
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  AppLogger.debug('Initializing SharedPreferences', tag: 'MAIN');
  final sharedPreferences = await SharedPreferences.getInstance();
  AppLogger.success('SharedPreferences initialized', tag: 'MAIN');

  AppLogger.info('Starting Flutter app with Riverpod', tag: 'MAIN');
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: const SignApp(),
    ),
  );
}

class SignApp extends StatelessWidget {
  const SignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Sign Display App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
            ),
            fontFamily: 'Roboto',
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.dark,
            ),
            fontFamily: 'Roboto',
          ),
          home: const SignPage(),
        );
      },
    );
  }
}
