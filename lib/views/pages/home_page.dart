import 'package:flutter/material.dart';
import 'package:flutter_basic_app/data/notifiers.dart';
import 'package:flutter_basic_app/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkNotifier,
      builder: (context, isDark, child) {
        return SingleChildScrollView(
          child: Center(
            child: Container(
              width: double.infinity,
              child: Column(
                children: [
                  HeroWidget(title: 'Home Page',),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      margin: EdgeInsets.all(20.0),
                      shadowColor: Colors.greenAccent,
                      child: Column(
                        children: [
                          Text(
                            'Welcome To our App'
                            ),
                            Text('This a demo basic Flutter App!'),
                        ],
                      ),
                        
                    ),
                  ),
              
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      margin: EdgeInsets.all(20.0),
                      shadowColor: Colors.greenAccent,
                      child: Column(
                        children: [
                          Text(
                            'Welcome To our App'
                            ),
                            Text('This a demo basic Flutter App!'),
                        ],
                      ),
                        
                    ),
                  ),
                ],
              ),
            ),
            
          ),
        );
      },
    );
  }
}
