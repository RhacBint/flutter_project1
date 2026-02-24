import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  int _selectedIndex = 0;

  final List<Widget> halaman = [

    Center(child: Text("Beranda")),

    Center(child: Text("Pesanan")),

    Center(child: Text("Inbox")),

    Center(child: Text("Akun")),

  ];

  void _onItemTapped(int index) {

    setState(() {

      _selectedIndex = index;

    });

  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: Scaffold(

        appBar: AppBar(
          title: Text("BKPM Drawer & Bottom Tab"),
        ),

        /// DRAWER KIRI
        drawer: Drawer(

          child: ListView(

            children: [

              UserAccountsDrawerHeader(

                accountName: Text("Nama User"),

                accountEmail: Text("user@email.com"),

                currentAccountPicture: CircleAvatar(
                  child: Icon(Icons.person),
                ),

              ),

              ListTile(
                leading: Icon(Icons.home),
                iconColor: Colors.black,
                title: Text("My File"),
              ),

              ListTile(
                leading: Icon(Icons.people),
                iconColor: Colors.black,
                title: Text("Shared with me"),
              ),

              ListTile(
                leading: Icon(Icons.access_time),
                iconColor: Colors.black,
                title: Text("Recent"),
              ),

              ListTile(
                leading: Icon(Icons.delete),
                iconColor: Colors.black,
                title: Text("Trash"),
              ),

              Divider(),

              Padding(
                padding: EdgeInsets.all(10),
                child: Text("Labels"),
              ),

              ListTile(
                leading: Icon(Icons.label),
                iconColor: Colors.black,
                title: Text("Family"),
              ),

            ],
          ),
        ),


        /// DRAWER KANAN
        endDrawer: Drawer(

          child: ListView(

            children: [

              DrawerHeader(

                decoration: BoxDecoration(
                  color: Colors.blue,
                ),

                child: Text(
                  "End Drawer",
                  style: TextStyle(color: Colors.white),
                ),

              ),

              ListTile(
                title: Text("Menu 1"),
              ),

              ListTile(
                title: Text("Menu 2"),
              ),

            ],
          ),
        ),


        /// BODY
        body: halaman[_selectedIndex],


        /// BOTTOM TAB
        bottomNavigationBar: BottomNavigationBar(

          currentIndex: _selectedIndex,

          onTap: _onItemTapped,

          items: [

            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              backgroundColor: Colors.black,
              label: "Beranda",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              backgroundColor: Colors.black,
              label: "Pesanan",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.mail),
              backgroundColor: Colors.black,
              label: "Inbox",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              backgroundColor: Colors.black,
              label: "Akun",
            ),

          ],
        ),

      ),
    );
  }
}