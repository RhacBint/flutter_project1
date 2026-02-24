// Async, Await dan Future

import 'dart:async';

Future<void> main(List<String> args) async {
  print("Ready. Sing");

  await Future.delayed(Duration(seconds: 5));
  line1();

  await Future.delayed(Duration(seconds: 3));
  line2();

  await Future.delayed(Duration(seconds: 2));
  line3();

  await Future.delayed(Duration(seconds: 1));
  line4();
}

void line1() {
  print("pernahkan kau merasa");
}

void line2() {
  print("pernahkan kau merasa......");
}

void line3() {
  print("pernahkan kau merasa");
}

void line4() {
  print("Hatimu hampa, pernahkah kau merasa hati mu kosong.....");
}
