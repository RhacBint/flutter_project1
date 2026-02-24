import 'package:flutter/material.dart';

class ButtonExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Button Example"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          RaisedButton(
            color: Colors.amber,
            child: Text("Raised Button"),
            onPressed: () {},
          ),
          MaterialButton(
            color: Colors.lime,
            child: Text("Material Button"),
            onPressed: () {},
          ),
          FlatButton(
            color: Colors.lightGreen,
            child: Text("FlatButton Button"),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
  
  RaisedButton({required MaterialColor color, required Text child, required Null Function() onPressed}) {}
  FlatButton({required MaterialColor color, required Text child, required Null Function() onPressed}) {}
}