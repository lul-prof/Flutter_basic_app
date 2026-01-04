import 'package:flutter/material.dart';
import 'package:flutter_basic_app/views/pages/login_page.dart';
import 'package:flutter_basic_app/widgets/hero_widget.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                HeroWidget(title: 'Prof Flutter Start',),
                FilledButton(
                  onPressed: () {
                    //?Navigation
                    Navigator.pushReplacement(context, 
                    MaterialPageRoute(builder: (context) {
                      //!Pass data(title) to the settingz page
                      return LoginPage();
                    },),
                    );
                  }, 
                  child: Text(
                    'Login'
                  ),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}