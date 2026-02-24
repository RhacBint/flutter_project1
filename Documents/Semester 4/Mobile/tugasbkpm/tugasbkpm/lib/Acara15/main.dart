import 'package:flutter/material.dart';
import 'scaffolding.dart';
// ganti import sesuai class yang mau dijalankan

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ScaffoldExample(),
      debugShowCheckedModeBanner: false,
    );
  }
}