import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Home(),
    debugShowCheckedModeBanner: false,
  ));
}

class Home extends StatefulWidget {
  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Home> {

  final List<String> gambar = [
    "cote.jpeg",
    "cote2.jpeg",
    "FireFly.jpeg"
  ];

  static const List<Color> warna = [
    Colors.redAccent,
    Colors.greenAccent,
    Colors.blueAccent
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: FractionalOffset.topCenter,
            end: FractionalOffset.bottomCenter,
            colors: [
              Colors.purple,
              Colors.deepPurple
            ],
          ),
        ),

        child: PageView.builder(
          controller: PageController(viewportFraction: 0.8),
          itemCount: gambar.length,

          itemBuilder: (context, i) {

            return Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 50
              ),

              child: Material(
                elevation: 8,

                child: Hero(
                  tag: gambar[i],

                  child: InkWell(

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HalamanDua(
                            gambar: gambar[i],
                            warna: warna[i],
                          ),
                        ),
                      );
                    },

                    child: Container(
                      color: warna[i],

                      child: Image.asset(
                        "assets/images/${gambar[i]}",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class HalamanDua extends StatelessWidget {

  final String gambar;
  final Color warna;

  HalamanDua({
    required this.gambar,
    required this.warna,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Gallery"),
        backgroundColor: Colors.purpleAccent,
      ),

      body: Stack(
        children: [

          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                colors: [
                  Colors.purple,
                  Colors.white,
                  Colors.deepPurple
                ],
              ),
            ),
          ),

          Center(
            child: Hero(
              tag: gambar,

              child: ClipOval(
                child: SizedBox(
                  width: 200,
                  height: 200,

                  child: InkWell(

                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      color: warna,

                      child: Image.asset(
                        "assets/images/$gambar",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}