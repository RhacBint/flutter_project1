import 'dart:io';

void main() {
  stdout.write("Masukkan hari: ");
  String? hari = stdin.readLineSync();

  switch (hari) {
    case "Senin":
      print("Segala sesuatu memiliki kesudahan...");
      break;
    case "Selasa":
      print("Setiap detik sangatlah berharga...");
      break;
    case "Rabu":
      print("Jika kamu tak menemukan buku...");
      break;
    case "Kamis":
      print("Belajarlah dari rasa sakit...");
      break;
    case "Jumat":
      print("Hidup tak selamanya tentang pacar.");
      break;
    case "Sabtu":
      print("Rumah bukan hanya sebuah tempat...");
      break;
    case "Minggu":
      print("Hanya seseorang yang takut yang bisa bertindak berani.");
      break;
    default:
      print("Hari tidak valid");
  }
}
