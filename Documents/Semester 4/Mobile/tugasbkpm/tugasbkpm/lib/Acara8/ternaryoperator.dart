import 'dart:io';

void main() {
  stdout.write("Apakah mau install aplikasi? (y/t): ");
  String? jawab = stdin.readLineSync();

  String hasil = (jawab == 'y')
      ? "Anda akan menginstall aplikasi dart"
      : "Aborted";

  print(hasil);
}
