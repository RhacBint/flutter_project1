import 'package:flutter/material.dart';

void main() {
  runApp(PaddingExample());
}

class PaddingExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(8.0),
          child: Card(
            child: Text('Hello World!'),
          ),
        ),
      ),
    );
  }
}