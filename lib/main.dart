import 'package:come_back_2025/view/data/constants.dart';
import 'package:come_back_2025/view/data/notifiere.dart';
import 'package:come_back_2025/view/pages/welcome.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    initThemeMode;
    // TODO: implement initState
    super.initState();
  }
   Stream<void> initThemeMode ()async*{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? repeat = prefs.getBool(kConstants.ThemeModeKey);
    isDarkModeNotifier.value = repeat ?? false;

  }
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: isDarkModeNotifier, builder: (context, isDarkMode, child) {
      return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: isDarkMode ?  Brightness.dark: Brightness.light,
        ),
      ),
      home: welcomeWidget(), // sax: halkaan lagu lifaaqaa widget-ka kugu xiran
    );
    },);
  }
}
