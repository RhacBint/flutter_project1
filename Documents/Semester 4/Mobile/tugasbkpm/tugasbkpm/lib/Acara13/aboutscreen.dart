import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About Developer")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/profile.jpg"),
            ),

            SizedBox(height: 20),

            Text(
              "Aldo Pandu Wicaksono",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text("Skills: Flutter, PHP, Laravel, MySQL, Figma"),

            SizedBox(height: 20),

            Text("Instagram: @aldopandu.dev"),
            Text("Twitter: @aldopandu"),
            Text("Facebook: fb.com/aldopandu"),
          ],
        ),
      ),
    );
  }
}
