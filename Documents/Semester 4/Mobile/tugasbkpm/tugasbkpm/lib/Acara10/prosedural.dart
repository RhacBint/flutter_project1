// Class menghitung luas persegi panjang
class PersegiPanjang {
  int panjang;
  int lebar;

  PersegiPanjang(this.panjang, this.lebar);

  int hitungLuas() {
    return panjang * lebar;
  }
}

void main() {
  var pp = PersegiPanjang(10, 5);
  print("Luas = ${pp.hitungLuas()}");
}
