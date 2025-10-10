import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:votestrategy/screens/splash_screen.dart';
import 'package:votestrategy/theme/app_theme.dart';
import 'package:votestrategy/utlis/app_storage.dart';
import 'routing/app_navigator.dart';
import 'routing/app_route_generator.dart';
import 'routing/app_route_names.dart';
import 'package:toastification/toastification.dart';

import 'services/api_links.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.initialize();
  await ApiLinks.init(environment: EnvironmentFlavours.production);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final botToastBuilder = BotToastInit();  
    return ToastificationWrapper(
      child: MaterialApp(
        title: 'Voter Strategy',
        builder: (context, child) {
          child = botToastBuilder(context,child);
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.0)),
            child: Theme(data: AppTheme.lightTheme, child: child),
          );
        },
        navigatorObservers: [BotToastNavigatorObserver()],
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
        initialRoute: AppRoutesNames.initial,
        navigatorKey: AppNavigation.navigatorKey,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}
