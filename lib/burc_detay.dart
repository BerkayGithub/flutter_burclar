import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_burclar/model/burc.dart';
import 'package:palette_generator/palette_generator.dart';

class BurcDetay extends StatefulWidget{
  final Burc secilenBurc;
  const BurcDetay({super.key, required this.secilenBurc});

  @override
  State<BurcDetay> createState() => _BurcDetayState();
}

class _BurcDetayState extends State<BurcDetay> {

  Color appBarRengi = Colors.pink;
  late PaletteGenerator generator;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => appBarRenginiBul());
  }

  @override
  Widget build(BuildContext context) {
    return sliverileDetaySayfasi(context);
  }

  Scaffold sliverileDetaySayfasi(BuildContext context) {
    return Scaffold(
    body: CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 250,
          pinned: true,
          backgroundColor: appBarRengi,
          flexibleSpace: FlexibleSpaceBar(
            background: Image.asset("assets/images/${widget.secilenBurc.buyukResim}", fit: BoxFit.cover),
            title: Text("${widget.secilenBurc.isim} Burcu ve Özellikleri", style: TextStyle(color: Colors.white)),
            centerTitle: true,
          ),
          foregroundColor: Colors.white,
        ),
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.all(8.0),
            margin: EdgeInsets.all(4.0),
            child: SingleChildScrollView(
              child: Text(widget.secilenBurc.detay, style: Theme.of(context).textTheme.bodyLarge),
            ),
          ),
        )
      ],
    ),
  );
  }

  Scaffold basitDetaySayfasi() {
    return Scaffold(
    appBar: AppBar(title: Text("Burç Detayı")),
    body: SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            Image.asset("assets/images/${widget.secilenBurc.buyukResim}"),
            Text(widget.secilenBurc.isim),
            Text(widget.secilenBurc.detay),
          ],
        ),
      ),
    ),
  );
  }

  void appBarRenginiBul() async {
    generator = await PaletteGenerator.fromImageProvider(AssetImage("assets/images/${widget.secilenBurc.buyukResim}"));
    appBarRengi = generator.dominantColor!.color;
    setState(() {

    });
  }
}