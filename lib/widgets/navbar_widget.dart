import 'package:flutter/material.dart';
import 'package:flutter_basic_app/data/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  ValueListenableBuilder(
      valueListenable:selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return  NavigationBar(
            backgroundColor: Colors.blueGrey,
            destinations: [
              NavigationDestination(
              icon: Icon(Icons.home,color: Colors.black,), label: "home"
              ),
              NavigationDestination(
              icon: Icon(Icons.person,color: Colors.black,), label: "Profile"
              ),
              NavigationDestination(
              
              icon: Icon(Icons.login,fontWeight: FontWeight.w700,color: Colors.black,), label: "Login"
              )
              ],
              
              onDestinationSelected: (int value){
                selectedPageNotifier.value=value;
              },
              selectedIndex: selectedPage,
          );
      },
    );
  }
}