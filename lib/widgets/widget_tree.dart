import 'package:flutter/material.dart';
import 'package:flutter_basic_app/data/constants.dart';
import 'package:flutter_basic_app/data/notifiers.dart';
import 'package:flutter_basic_app/views/pages/home_page.dart';
import 'package:flutter_basic_app/views/pages/logout_page.dart';
import 'package:flutter_basic_app/views/pages/profile_page.dart';
import 'package:flutter_basic_app/views/pages/settings_page.dart';
import 'package:flutter_basic_app/widgets/drawer_widget.dart';
import 'package:flutter_basic_app/widgets/floating_action_bar.dart';
import 'package:flutter_basic_app/widgets/navbar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';


List<Widget>pages=[
  HomePage(),
  ProfilePage(),
  LogoutPage(),
];


class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(
            title: Text("Basic App"),
      
            titleTextStyle: TextStyle(
              fontSize: 25.0,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),

            actions: [
              IconButton(onPressed: () async {
                isDarkNotifier.value=!isDarkNotifier.value;
                final SharedPreferences prefs=
                  await SharedPreferences.getInstance();
                await prefs.setBool(Kconstants.isDarkKey, isDarkNotifier.value);

                
              }, 
              icon: ValueListenableBuilder(
                valueListenable: isDarkNotifier,
                builder: (context, isDark, child) {
                  return  Icon(
                  isDark?  Icons.light_mode_outlined : Icons.dark_mode_rounded);
                },
              ),
            
              ),
              //!Navigation
              IconButton(
                onPressed:() {
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context) {
                    //!Pass data(title) to the settingz page
                    return SettinsPage(title:'Settings page',);
                  },),
                  );

                }, 
                icon: Icon(
                  Icons.settings_applications_rounded
                  ),
                ),
            ],
      
            backgroundColor: Colors.blue,
            centerTitle: true,
          ),
      
          
          body: ValueListenableBuilder(
            valueListenable: selectedPageNotifier,
          builder: (context, selectedPage, child) {
            return pages.elementAt(selectedPage);
          },),
           
          //!Drawer
          drawer: DrawerWidget(),

          //!floatingActionButton
          floatingActionButton:FloatingActionBar(),

          //!Bottom Navigation Bar
          bottomNavigationBar:NavbarWidget(),
      
        );
  }
}