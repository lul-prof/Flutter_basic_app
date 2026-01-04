import 'package:flutter/material.dart';
import 'package:flutter_basic_app/views/pages/welcome_page.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
            backgroundColor: Colors.blueAccent,
            child: Column(
              
              children: [
                DrawerHeader(child: Text("Welcome",textAlign: TextAlign.center,style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),)),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: (){
                        Navigator.push(
                          context, MaterialPageRoute(
                            builder: (context) {
                              return WelcomePage();
                            },),);
                    }, 
                    child: Text(
                      'Logout'
                      ),),
                  ],
                ),


                SizedBox(
                  height: 10.0,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Login"),
                    Icon(Icons.login),
                  ],
                ),
              ],
            ),
            
          );
  }
}