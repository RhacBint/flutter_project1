import 'package:flutter/material.dart';

class FormExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Form Example"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          child: Column(
            children: <Widget>[
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Username",
                ),
              ),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                ),
              ),
              RaisedButton(
                child: Text("Login"),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }  
  RaisedButton({required Text child, required Null Function() onPressed}) {}
}