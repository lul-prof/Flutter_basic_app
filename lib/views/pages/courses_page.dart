import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_basic_app/data/activity_class.dart';
import 'package:flutter_basic_app/widgets/hero_widget.dart';
import 'package:http/http.dart' as http;

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  @override
  void initState() {
    getData();
    super.initState();
  }

  Future getData() async {
    var url = Uri.parse('https://corsproxy.io/?https://bored-api.appbrewery.com/random');

    var response = await http.get(url);
    if (response.statusCode == 200) {
     return Activity.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      throw Exception('Failed to load album');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        future: getData(),
        builder: (context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasData) {
            Activity activity= snapshot.data;
            return Center(
              child: Container(child: Column(children: [
                Text(
                  "Courses"
                  ),
                  Text(activity.activity),
                  ],),),
            );
          }else{
            return Center(
              child: Column(
                children: [
                  //!make hero unique
                  HeroWidget(title: 'Error-${DateTime.now().millisecondsSinceEpoch}'),
                  Text(
                    'Error'
                    ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
