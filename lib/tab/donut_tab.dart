import 'package:donut_app_8sc/utils/donut_tile.dart';
import 'package:flutter/material.dart';

class DonutTab extends StatelessWidget {
  DonutTab({super.key});

  //List of donuts
  final List donutOnSale = [
    // donutFlavour, donutPrice, donutColor, donutImagePath, donutProvider
    ['Double Western Bacon', '100', Colors.brown, "lib/icons/cat.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/cat.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/cat.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/cat.png", 'Don chuy'],

    ['Double Western Bacon', '100', Colors.brown, "lib/icons/cat.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/cat.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/cat.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/cat.png", 'Don chuy'],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      //se encarga de acomodar elementos dentro del grid
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //numero de columnas
        crossAxisCount:2,
        //Aspect Ratio
        childAspectRatio: 1 / 1.5,
        ),
        //Cuantos elemetnos
        itemCount: donutOnSale.length ,
      //lo que se va a construir en el grids
      itemBuilder: (context, index){
        return DonutTile(
          donutFlavour: donutOnSale[index][0],
          donutPrice: donutOnSale[index][1],
          donutColor: donutOnSale[index][2],
          donutImagePath: donutOnSale[index][3],
          donutProvider: donutOnSale[index][4],
        );
      }
    );
  }
}