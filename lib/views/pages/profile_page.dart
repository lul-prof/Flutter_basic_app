import 'package:flutter/material.dart';
import 'package:flutter_basic_app/data/notifiers.dart';
import 'package:flutter_basic_app/views/pages/courses_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkNotifier,
      builder: (context, isDark, child) {
        return Center(
          child: Column(
            children: [
              SizedBox(
                height: 10.0,
              ),
              Text(
                "Profile Page",
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              //!For Automated Circular profile picture and stuff
              CircleAvatar(
                radius: 50.0,
                backgroundImage: AssetImage('assets/images/chat.png'),
              ),
              SizedBox(
                height: 10.0,
              ),
              FilledButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:(context) {
                    return CoursesPage();
                  },),);
              }, child: 
              Text(
                'Courses'
              ),
              ),

            ],
          ),
        );
      },
    );
  }
}