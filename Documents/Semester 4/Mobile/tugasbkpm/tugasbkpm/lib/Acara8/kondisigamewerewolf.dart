import 'dart:io';

void main() {
  stdout.write("Masukkan nama: ");
  String nama = stdin.readLineSync() ?? "";

  stdout.write("Masukkan peran: ");
  String peran = stdin.readLineSync() ?? "";

  if (nama == "") {
    print("Nama harus diisi!");
  } 
  else if (peran == "") {
    print("Halo $nama, Pilih peranmu untuk memulai game!");
  } 
  else {
    print("Selamat datang di Dunia Werewolf, $nama");

    if (peran == "Penyihir") {
      print("Halo Penyihir $nama, kamu dapat melihat siapa yang menjadi werewolf!");
    } 
    else if (peran == "Guard") {
      print("Halo Guard $nama, kamu akan membantu melindungi temanmu dari serangan werewolf.");
    } 
    else if (peran == "Werewolf") {
      print("Halo Werewolf $nama, Kamu akan memakan mangsa setiap malam!");
    }
  }
}
