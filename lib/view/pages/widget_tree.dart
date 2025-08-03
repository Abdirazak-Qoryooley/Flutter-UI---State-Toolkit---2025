import 'package:come_back_2025/view/data/constants.dart';
import 'package:come_back_2025/view/data/notifiere.dart';
import 'package:come_back_2025/view/pages/home.dart';
import 'package:come_back_2025/view/pages/navbar_widget.dart';
import 'package:come_back_2025/view/pages/profile.dart';
import 'package:come_back_2025/view/pages/setting.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Sax: isticmaal magacyo class sida HomePage() iyo ProfilePage()
List<Widget> pages = [
  HomePage(),
  ProfilePage(),
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Course'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: ()async {
              isDarkModeNotifier.value = !isDarkModeNotifier.value;
              final SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.setBool(kConstants.ThemeModeKey, isDarkModeNotifier.value);

              
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkModeNotifier,
              builder: (context, isDarkMode, child) {
                return Icon(isDarkMode ?Icons.light_mode  : Icons.dark_mode);
              },
            ),
            
          ),
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return SettingWidget(title: 'Flutter Road Map',);
            }));
            
          }, icon: Icon(Icons.settings))
        ],
      ),
      body: ValueListenableBuilder<int>(
        valueListenable: selectPageNotifier,
        builder: (context, selectPage, child) {
          return pages.elementAt(selectPage);
        },
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
