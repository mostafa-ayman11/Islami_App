import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled9/Providers/Most_Recent_Providers.dart';
import 'package:untitled9/ui/Home/Home_Screen.dart';
import 'package:untitled9/ui/Home/Taps/quran/sura_detils.dart';
import 'package:untitled9/ui/Home/Taps/radio/Radio.dart';
import 'package:untitled9/ui/on_Bording_Screen/On_Bording_Screen.dart';
import 'package:untitled9/utils/App_Theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: OnBoardingPage.routeName,
      routes: {
        HomeScreen.routNmae: (context) => HomeScreen(),
        SuraDetils.routName: (context) => SuraDetils(),
        OnBoardingPage.routeName: (context) => OnBoardingPage(),
        RadioTap.routeName: (context) => RadioTap(),
      },
      theme: AppTheme.DarkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
