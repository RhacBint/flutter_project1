class Lingkaran {
  double _r = 0;

  // setter dengan validasi
  set radius(double value) {
    if (value < 0) {
      _r = value * -1;
    } else {
      _r = value;
    }
  }

  // getter
  double get radius => _r;

  double get luas => 3.14 * _r * _r;
}
