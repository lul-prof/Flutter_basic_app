import 'package:flutter/material.dart';
import 'package:flutter_basic_app/data/constants.dart';
import 'package:flutter_basic_app/data/notifiers.dart';
import 'package:flutter_basic_app/views/pages/welcome_page.dart';
import 'package:shared_preferences/shared_preferences.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkNotifier,
      builder: (context,isDark,child) {
        return  SafeArea(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.black,
            brightness: isDark ? Brightness.dark :Brightness.light,
            )
        ),

        //!Scaffold
        home: MyHomePage(),
      
      ),
    );
      },
    );
  }
}


//Stateful Widget
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    initThemeMode();
    super.initState();
  
  }

  void initThemeMode()async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? repeat = prefs.getBool(Kconstants.isDarkKey);
    isDarkNotifier.value=repeat??false;
  }
  //!var

  @override
  Widget build(BuildContext context) {
    return WelcomePage();
  }
}
