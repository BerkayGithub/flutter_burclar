class Burc{
  final String isim;
  final String tarih;
  final String detay;
  final String kucukResim;
  final String buyukResim;

  Burc(this.isim, this.tarih, this.detay, this.kucukResim, this.buyukResim);

  @override
  String toString() {
    return 'Burc{isim: $isim, tarih: $tarih, kucukResim: $kucukResim, buyukResim: $buyukResim}';
  }
}