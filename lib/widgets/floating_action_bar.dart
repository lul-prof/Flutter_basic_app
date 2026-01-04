import 'package:flutter/material.dart';

class FloatingActionBar extends StatefulWidget {
  const FloatingActionBar({super.key});

  @override
  State<FloatingActionBar> createState() => _FloatingActionBarState();
}

class _FloatingActionBarState extends State<FloatingActionBar> {
  @override
  Widget build(BuildContext context) {
    return  Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.add,color: Colors.white,size:30.0),
                onPressed: (){}),
      
                SizedBox(
                  height: 10.0,
                ),  
      
                FloatingActionButton(
                backgroundColor: Colors.greenAccent,  
                child: Icon(Icons.add_a_photo_rounded),
                onPressed: (){}),
            ],
          );
  }
}