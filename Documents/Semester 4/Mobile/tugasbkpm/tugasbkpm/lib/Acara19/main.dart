import 'package:flutter/material.dart';
import 'routes.dart';

void main() {

  runApp(MyRouteGenerator());

}

class MyRouteGenerator extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      onGenerateRoute: RouteGenerator.generateRoute,

    );
  }
}