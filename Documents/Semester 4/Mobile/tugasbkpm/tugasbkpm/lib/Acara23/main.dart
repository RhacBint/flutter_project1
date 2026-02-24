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

  final List<Color> warna = [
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
              Colors.white,
              Colors.purpleAccent,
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
                            colors: warna[i],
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

class HalamanDua extends StatefulWidget {

  HalamanDua({required this.gambar, required this.colors});

  final String gambar;
  final Color colors;

  @override
  HalamanDuaState createState() => HalamanDuaState();
}

class Pilihan {

  const Pilihan({required this.teks, required this.warna});

  final String teks;
  final Color warna;
}

List<Pilihan> listPilihan = const <Pilihan>[
  Pilihan(teks: "Red", warna: Colors.red),
  Pilihan(teks: "Green", warna: Colors.green),
  Pilihan(teks: "Blue", warna: Colors.blue),
];

class HalamanDuaState extends State<HalamanDua> {

  Color warna = Colors.grey;

  void _pilihannya(Pilihan pilihan) {
    setState(() {
      warna = pilihan.warna;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Gallery"),
        backgroundColor: Colors.purpleAccent,

        actions: <Widget>[

          PopupMenuButton<Pilihan>(
            onSelected: _pilihannya,

            itemBuilder: (BuildContext context) {

              return listPilihan.map((Pilihan x) {

                return PopupMenuItem<Pilihan>(
                  child: Text(x.teks),
                  value: x,
                );

              }).toList();

            },
          ),

        ],
      ),

      body: Stack(
        children: <Widget>[

          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                colors: [
                  Colors.purple,
                  warna,
                  Colors.deepPurple
                ],
              ),
            ),
          ),

          Center(
            child: Hero(
              tag: widget.gambar,

              child: ClipOval(
                child: SizedBox(
                  width: 200,
                  height: 200,

                  child: InkWell(

                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      color: widget.colors,

                      child: Image.asset(
                        "assets/images/${widget.gambar}",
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