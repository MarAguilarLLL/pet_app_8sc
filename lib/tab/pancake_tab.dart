import 'package:donut_app_8sc/utils/pancake_tile.dart';
import 'package:flutter/material.dart';

class PanCakeTab extends StatelessWidget {
  PanCakeTab({super.key});

  //List of donuts
  final List pancakeOnSale = [
    // donutFlavour, donutPrice, donutColor, donutImagePath, donutProvider
    ['Double Western Bacon', '100', Colors.brown, "lib/icons/bunny.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/bunny.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/bunny.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/bunny.png", 'Don chuy'],

    ['Double Western Bacon', '100', Colors.brown, "lib/icons/bunny.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/bunny.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/bunny.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/bunny.png", 'Don chuy'],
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
        itemCount: pancakeOnSale.length ,
      //lo que se va a construir en el grids
      itemBuilder: (context, index){
        return PancakeTile(
          pancakeFlavour: pancakeOnSale[index][0],
          pancakePrice: pancakeOnSale[index][1],
          pancakeColor: pancakeOnSale[index][2],
          pancakeImagePath: pancakeOnSale[index][3],
          pancakeProvider: pancakeOnSale[index][4],
        );
      }
    );
  }
}