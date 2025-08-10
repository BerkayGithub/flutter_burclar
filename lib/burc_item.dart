import 'package:flutter/material.dart';
import 'package:flutter_burclar/burc_detay.dart';
import 'package:flutter_burclar/model/burc.dart';

class BurcItem extends StatelessWidget{
  final Burc listelenenBurc;
  const BurcItem({super.key, required this.listelenenBurc});

  @override
  Widget build(BuildContext context) {
    var myTextStyle = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListTile(
            onTap: (){
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BurcDetay(secilenBurc: listelenenBurc)));
            },
            leading: Image.asset('assets/images/${listelenenBurc.kucukResim}', width: 64, height: 64,),
            title: Text(listelenenBurc.isim, style: myTextStyle.headlineSmall),
            subtitle: Text(listelenenBurc.tarih, style: myTextStyle.bodyLarge),
            trailing: Icon(Icons.arrow_forward),
          ),
        ),
      ),
    );
  }

}