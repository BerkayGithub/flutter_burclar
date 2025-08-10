import 'package:flutter/material.dart';
import 'package:flutter_burclar/burc_item.dart';
import 'package:flutter_burclar/data/strings.dart';

import 'model/burc.dart';

class BurcListesi extends StatelessWidget{

  late List<Burc> tumBurclar;
  BurcListesi({super.key}){
    tumBurclar = verileriCek();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Burçlar Listesi")),
      body: Center(
        child: ListView.builder(itemBuilder: (context, index){
          return BurcItem(listelenenBurc: tumBurclar[index]);
        }, itemCount: tumBurclar.length),
      ),
    );
  }

  List<Burc> verileriCek() {
    List<Burc> gecici = [];
    for(int i = 0 ; i < Strings.BURC_ADLARI.length ; i++){
      var isim = Strings.BURC_ADLARI[i];
      var tarih = Strings.BURC_TARIHLERI[i];
      var detay = Strings.BURC_GENEL_OZELLIKLERI[i];
      var kucukResim = "${Strings.BURC_ADLARI[i].toLowerCase()}${i+1}.png";
      var buyukResim = "${Strings.BURC_ADLARI[i].toLowerCase()}_buyuk.png";
      var burcekle = Burc(isim, tarih, detay, kucukResim, buyukResim);
      gecici.add(burcekle);
    }
    print(gecici);
    return gecici;
  }

}