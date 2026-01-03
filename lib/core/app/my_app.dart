import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:the_coman_flutter/futerue/sebha/presentation/screens/sebha_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // initializeHWFSize(context);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return MaterialApp(
      locale: const Locale('en'),
      // home: LoginScreen(),
      home: const SebhaScreen(),
      // localizationsDelegates: const [
      //   S.delegate,
      //   GlobalMaterialLocalizations.delegate,
      //   GlobalWidgetsLocalizations.delegate,
      //   GlobalCupertinoLocalizations.delegate,
      // ],
      // supportedLocales: S.delegate.supportedLocales,
      debugShowCheckedModeBanner: false,
      title: 'Flutter Task',
      // theme: AppThemeData.lightTheme(),
      // initialRoute: AppRoutes.splashScreen,
      // onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
