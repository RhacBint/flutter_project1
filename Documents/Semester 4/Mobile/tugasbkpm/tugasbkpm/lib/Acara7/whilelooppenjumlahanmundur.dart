void main() {
  var deret = 5;
  var jumlah = 0;

  while (deret > 0) {
    jumlah += deret; // tambah ke total
    deret--; // kurangi 1

    print('Jumlah saat ini: ' + jumlah.toString());
  }

  print('Jumlah akhir: ' + jumlah.toString());
}
