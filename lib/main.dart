import 'package:flutter/material.dart';
import 'package:votestrategy/screens/splash_screen.dart';
import 'package:votestrategy/theme/app_theme.dart';
import 'package:votestrategy/utlis/app_storage.dart';
import 'routing/app_navigator.dart';
import 'routing/app_route_generator.dart';
import 'routing/app_route_names.dart';
import 'package:toastification/toastification.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();
   AppStorage.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp(
        title: 'Voter Strategy', 
        builder: (context, child) {
        return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(1.0),
            ),
            child: Theme(
              data: AppTheme.lightTheme,
              child: child!,
            ));
      },
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
        initialRoute: AppRoutesNames.initial,
        navigatorKey: AppNavigation.navigatorKey,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}