import 'package:flutter/material.dart';

void main() {
  runApp(BelajarImage());
}

class BelajarImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Classroom of the Elite"),
            centerTitle: true,
            titleTextStyle: TextStyle(
              color: Colors.blueAccent,
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
            ),
        ),
        body: Center(
          child: Image.asset(
            'assets/images/cote.jpeg',
          ),
        ),
      ),
    );
  }
}