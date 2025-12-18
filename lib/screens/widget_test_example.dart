import 'package:flutter/material.dart';

class WidgetTestExample extends StatelessWidget {
   const  WidgetTestExample({super.key, required this.title, required this.message});

 
 final String title;
 final String message;


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Text(message),
        ),
    );
  }
}