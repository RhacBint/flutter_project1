// Future.delayed (tanpa async await)

import 'dart:async';

void main(List<String> args) {
  print("Life");

  Future.delayed(Duration(seconds: 3), () {
    print("is never flat");
  });
}
