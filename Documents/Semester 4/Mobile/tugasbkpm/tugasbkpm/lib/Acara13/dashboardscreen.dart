import 'package:flutter/material.dart';
import 'aboutscreen.dart';

class DashboardScreen extends StatelessWidget {

  Widget jobCard(String title, String company, String location, String salary) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text("$company\n$location\n$salary"),
        isThreeLine: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Job List"),
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutScreen()),
              );
            },
          )
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
          jobCard("Frontend Developer", "PT Teknologi Nusantara", "Jakarta", "Rp 6-8 juta"),
          jobCard("UI/UX Designer", "PT Kreatif Digital", "Bandung", "Rp 5-7 juta"),
          jobCard("Backend Developer", "PT Solusi Sistem", "Surabaya", "Rp 7-10 juta"),
        ],
      ),
    );
  }
}
